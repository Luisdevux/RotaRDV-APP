// lib/features/auth/auth_viewmodel.dart

import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import '../../core/widgets/app_avatar.dart';
import '../../services/auth_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../core/network/dio_client.dart';
import '../../services/background_location_service.dart';
import '../../services/sync_service.dart';
import '../../core/database/local_database.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthService _authService = AuthService();
  
  bool isLoadingGoogle = false;
  bool isLoadingLocal = false;
  bool isLoadingRecover = false;
  bool isLoadingReset = false;
  String? errorMessage;
  Map<String, dynamic>? currentUser;
  List<Map<String, dynamic>> _availableVehicles = [];
  Map<String, dynamic> _companyConfig = {};

  Future<bool> login(String email, String senha) async {
    isLoadingLocal = true;
    errorMessage = null;
    notifyListeners();

    try {
      final result = await _authService.login(email, senha);
      if (result != null && result['data']?['user'] != null) {
        final user = Map<String, dynamic>.from(result['data']['user']);
        final accessToken = user['accessToken'] ?? user['accesstoken'] ?? '';
        final refreshToken = user['refreshToken'] ?? user['refreshtoken'] ?? '';
        
        user['accessToken'] = accessToken;
        user['refreshToken'] = refreshToken;
        currentUser = user;

        final prefs = await SharedPreferences.getInstance();
        final lastUserId = prefs.getString('lastUserId');
        final currentUserId = (user['_id'] ?? user['id'] ?? '').toString();

        // Se for um usuário DIFERENTE do anterior:
        if (lastUserId != null && lastUserId.isNotEmpty && currentUserId.isNotEmpty && lastUserId != currentUserId) {
          debugPrint('[AuthViewModel] Novo usuário detectado ($lastUserId -> $currentUserId)');
          await prefs.remove('fechamentosRdv');
          await prefs.remove('availableVehicles');
          await prefs.remove('companyConfig');
          try {
            final hasPending = await SyncService().hasPendingSync();
            if (!hasPending) {
              final isar = LocalDatabase.isar;
              await isar.writeTxn(() async {
                await isar.clear();
              });
              debugPrint('[AuthViewModel] Banco Isar resetado para o novo motorista (sem pendências).');
            } else {
              debugPrint('[AuthViewModel] Há pendências locais do motorista anterior. Isolando instâncias no Isar.');
            }
          } catch (e) {
            debugPrint('[AuthViewModel] Erro ao verificar pendências/resetar Isar: $e');
          }
        }

        // Abre/alterna instância isolada do Isar dedicada a este motorista (Item 2.2)
        if (currentUserId.isNotEmpty) {
          await LocalDatabase.openForUser(currentUserId);
        }

        await prefs.setString('currentUser', jsonEncode(currentUser));
        await prefs.setString('accessToken', accessToken);
        if (refreshToken.isNotEmpty) {
          await prefs.setString('refreshToken', refreshToken);
        }
        if (user['veiculo_id'] is Map) {
          await prefs.setString('currentVehicle', jsonEncode(user['veiculo_id']));
        }
        await prefs.setString('lastUserId', currentUserId);
        if (user['email'] != null) {
          await prefs.setString('lastUserEmail', user['email'].toString());
        }

        // Reseta o estado de sessão expirada
        DioClient.resetSessionExpired();

        // Dispara sincronização em segundo plano imediatamente após reautenticação
        SyncService().syncAll();

        return true;
      }
      return false;
    } catch (e) {
      errorMessage = e.toString().replaceAll('Exception: ', '');
      return false;
    } finally {
      isLoadingLocal = false;
      notifyListeners();
    }
  }

  Future<bool> loginWithGoogle() async {
    isLoadingGoogle = true;
    errorMessage = null;
    notifyListeners();

    try {
      final result = await _authService.signInWithGoogle();
      if (result != null && result['data']?['user'] != null) {
        final user = Map<String, dynamic>.from(result['data']['user']);
        final accessToken = user['accessToken'] ?? user['accesstoken'] ?? '';
        final refreshToken = user['refreshToken'] ?? user['refreshtoken'] ?? '';
        
        user['accessToken'] = accessToken;
        user['refreshToken'] = refreshToken;
        currentUser = user;

        final prefs = await SharedPreferences.getInstance();
        final lastUserId = prefs.getString('lastUserId');
        final currentUserId = (user['_id'] ?? user['id'] ?? '').toString();

        // Se for um usuário DIFERENTE do anterior:
        if (lastUserId != null && lastUserId.isNotEmpty && currentUserId.isNotEmpty && lastUserId != currentUserId) {
          debugPrint('[AuthViewModel] Novo usuário Google detectado ($lastUserId -> $currentUserId)');
          await prefs.remove('fechamentosRdv');
          await prefs.remove('availableVehicles');
          await prefs.remove('companyConfig');
          try {
            final hasPending = await SyncService().hasPendingSync();
            if (!hasPending) {
              final isar = LocalDatabase.isar;
              await isar.writeTxn(() async {
                await isar.clear();
              });
              debugPrint('[AuthViewModel] Banco Isar resetado para o novo motorista (sem pendências).');
            } else {
              debugPrint('[AuthViewModel] Há pendências locais do motorista anterior. Isolando instâncias no Isar.');
            }
          } catch (e) {
            debugPrint('[AuthViewModel] Erro ao verificar pendências/resetar Isar: $e');
          }
        }

        // Abre/alterna instância isolada do Isar dedicada a este motorista (Item 2.2)
        if (currentUserId.isNotEmpty) {
          await LocalDatabase.openForUser(currentUserId);
        }

        await prefs.setString('currentUser', jsonEncode(currentUser));
        await prefs.setString('accessToken', accessToken);
        if (refreshToken.isNotEmpty) {
          await prefs.setString('refreshToken', refreshToken);
        }
        if (user['veiculo_id'] is Map) {
          await prefs.setString('currentVehicle', jsonEncode(user['veiculo_id']));
        }
        await prefs.setString('lastUserId', currentUserId);
        if (user['email'] != null) {
          await prefs.setString('lastUserEmail', user['email'].toString());
        }

        // Reseta o estado de sessão expirada
        DioClient.resetSessionExpired();

        // Dispara sincronização em segundo plano imediatamente após reautenticação
        SyncService().syncAll();

        return true;
      }
      if (result != null) {
        errorMessage = result['customMessage'] ?? result['message'] ?? 'Dados de usuário não retornados pela API.';
        await _authService.signOutGoogle();
        return false;
      }
      return false;
    } catch (e) {
      errorMessage = e.toString().replaceAll('Exception: ', '');
      try {
        await _authService.signOutGoogle();
      } catch (_) {}
      return false;
    } finally {
      isLoadingGoogle = false;
      notifyListeners();
    }
  }

  Map<String, dynamic>? get currentVehicle {
    if (currentUser != null && currentUser!['veiculo_id'] is Map) {
      return Map<String, dynamic>.from(currentUser!['veiculo_id']);
    }
    return null;
  }

  List<Map<String, dynamic>> get availableVehicles {
    if (_availableVehicles.isNotEmpty) {
      return List<Map<String, dynamic>>.unmodifiable(_availableVehicles);
    }
    final current = currentVehicle;
    return current != null ? [current] : const [];
  }

  Map<String, dynamic> get companyConfig => _companyConfig;

  bool get permitirTrocarVeiculo {
    final comb = _companyConfig['combustivel'];
    if (comb is Map && comb['permitir_motorista_trocar_veiculo'] is bool) {
      return comb['permitir_motorista_trocar_veiculo'] as bool;
    }
    return true;
  }

  bool get exigirNumeroNotaAbastecimento {
    final comb = _companyConfig['combustivel'];
    if (comb is Map && comb['exigir_numero_nota_abastecimento'] is bool) {
      return comb['exigir_numero_nota_abastecimento'] as bool;
    }
    return false;
  }

  bool get exigirComprovanteFoto {
    final comb = _companyConfig['combustivel'];
    if (comb is Map) {
      if (comb['exigir_comprovante_abastecimento'] is bool) {
        return comb['exigir_comprovante_abastecimento'] as bool;
      }
      if (comb['exigir_comprovante_foto'] is bool) {
        return comb['exigir_comprovante_foto'] as bool;
      }
    }
    return false;
  }

  Map<String, dynamic>? findVehicleById(String? vehicleId) {
    if (vehicleId != null && vehicleId.isNotEmpty) {
      for (final v in _availableVehicles) {
        final vid = (v['_id'] ?? v['id'])?.toString();
        if (vid == vehicleId) return v;
      }
      final current = currentVehicle;
      if (current != null && (current['_id'] ?? current['id'])?.toString() == vehicleId) {
        return current;
      }
    }
    return currentVehicle;
  }

  void _loadCachedCompanyAndVehicles(SharedPreferences prefs) {
    final vehiclesStr = prefs.getString('availableVehicles');
    if (vehiclesStr != null && vehiclesStr.isNotEmpty) {
      try {
        final decoded = jsonDecode(vehiclesStr);
        if (decoded is List) {
          _availableVehicles = decoded
              .whereType<Map>()
              .map((m) => Map<String, dynamic>.from(m))
              .toList();
        }
      } catch (e) {
        debugPrint('[AuthViewModel] Erro ao decodificar availableVehicles: $e');
      }
    } else {
      _availableVehicles = [];
    }

    final configStr = prefs.getString('companyConfig');
    if (configStr != null && configStr.isNotEmpty) {
      try {
        final decoded = jsonDecode(configStr);
        if (decoded is Map) {
          _companyConfig = Map<String, dynamic>.from(decoded);
        }
      } catch (e) {
        debugPrint('[AuthViewModel] Erro ao decodificar companyConfig: $e');
      }
    } else {
      _companyConfig = {};
    }
  }

  // Variáveis de controle para evitar múltiplas requisições simultâneas de perfil
  bool _isFetchingProfile = false;
  DateTime? _lastFetchProfileTime;

  // Recarrega os dados do motorista e veículo salvos no SharedPreferences
  Future<void> reloadUserFromStorage({bool notify = true}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userStr = prefs.getString('currentUser');
      if (userStr != null) {
        currentUser = Map<String, dynamic>.from(jsonDecode(userStr));
      }
      final vehicleStr = prefs.getString('currentVehicle');
      if (vehicleStr != null && currentUser != null) {
        currentUser!['veiculo_id'] = jsonDecode(vehicleStr);
      }
      _loadCachedCompanyAndVehicles(prefs);
      if (notify) {
        notifyListeners();
      }
    } catch (e) {
      debugPrint('[AuthViewModel] Erro ao recarregar dados do usuário: $e');
    }
  }

  // Busca os dados cadastrais mais recentes do motorista na API (/usuarios/:id)
  Future<void> fetchProfile({bool force = false}) async {
    if (_isFetchingProfile) return;
    if (!force && _lastFetchProfileTime != null &&
        DateTime.now().difference(_lastFetchProfileTime!).inSeconds < 30) {
      return;
    }

    _isFetchingProfile = true;
    try {
      final userId = currentUser?['_id'] ?? currentUser?['id'];
      if (userId == null) return;

      final response = await DioClient.get('/usuarios/$userId');
      if (response.statusCode == 200 || response.statusCode == 201) {
        final body = jsonDecode(response.body);
        final userData = body['data'];
        if (userData != null && userData is Map) {
          currentUser = {...?currentUser, ...Map<String, dynamic>.from(userData)};
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('currentUser', jsonEncode(currentUser));
          if (userData['veiculo_id'] is Map) {
            await prefs.setString('currentVehicle', jsonEncode(userData['veiculo_id']));
          }
          _lastFetchProfileTime = DateTime.now();
          notifyListeners();
          debugPrint('[AuthViewModel] Perfil do motorista atualizado com sucesso da API.');
        }
      }
    } catch (e) {
      debugPrint('[AuthViewModel] Não foi possível atualizar perfil da API (offline ou erro): $e');
    } finally {
      _isFetchingProfile = false;
    }
  }

  // Atualiza foto de perfil: salva em disco para suporte offline imediato e envia para a API
  Future<bool> updateProfilePhoto(File imageFile) async {
    final userId = (currentUser?['_id'] ?? currentUser?['id'])?.toString();
    if (userId == null || userId.isEmpty) return false;

    // 1. Salva imediatamente em disco local para disponibilidade offline
    final localAvatar = await AvatarCacheService.saveLocalAvatar(userId, imageFile);
    notifyListeners();

    // 2. Se offline, salva flag de pendência para sincronização posterior
    final prefs = await SharedPreferences.getInstance();
    try {
      final connectivity = await Connectivity().checkConnectivity();
      final isOffline = connectivity.contains(ConnectivityResult.none) || connectivity.isEmpty;

      if (isOffline) {
        await prefs.setString('pending_avatar_upload_$userId', localAvatar.path);
        return false;
      }

      // 3. Envia para o endpoint /usuarios/:id/foto
      final res = await DioClient.uploadFile(
        '/usuarios/$userId/foto',
        file: localAvatar,
        fieldName: 'file',
      );

      if (res.statusCode == 200 || res.statusCode == 201) {
        await prefs.remove('pending_avatar_upload_$userId');
        final data = res.data is Map ? res.data : jsonDecode(res.body);
        final newUrl = data?['data']?['dados']?['foto_perfil'] ??
            data?['dados']?['foto_perfil'] ??
            data?['data']?['foto_perfil'];
        if (newUrl != null) {
          currentUser = {...?currentUser, 'foto_perfil': newUrl.toString()};
          await prefs.setString('currentUser', jsonEncode(currentUser));
          notifyListeners();
        }
        return true;
      } else {
        await prefs.setString('pending_avatar_upload_$userId', localAvatar.path);
        return false;
      }
    } catch (e) {
      debugPrint('[AuthViewModel] Falha ao enviar foto para API, agendada para sync: $e');
      await prefs.setString('pending_avatar_upload_$userId', localAvatar.path);
      return false;
    }
  }

  // Remove foto de perfil do motorista localmente e no servidor
  Future<bool> deleteProfilePhoto() async {
    final userId = (currentUser?['_id'] ?? currentUser?['id'])?.toString();
    if (userId == null || userId.isEmpty) return false;

    await AvatarCacheService.deleteLocalAvatar(userId);
    currentUser = {...?currentUser, 'foto_perfil': null};
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('currentUser', jsonEncode(currentUser));
    await prefs.remove('pending_avatar_upload_$userId');
    notifyListeners();

    try {
      final connectivity = await Connectivity().checkConnectivity();
      final isOffline = connectivity.contains(ConnectivityResult.none) || connectivity.isEmpty;

      if (isOffline) {
        await prefs.setBool('pending_avatar_delete_$userId', true);
        return false;
      }

      final res = await DioClient.delete('/usuarios/$userId/foto');
      if (res.statusCode == 200 || res.statusCode == 204) {
        await prefs.remove('pending_avatar_delete_$userId');
        return true;
      } else {
        await prefs.setBool('pending_avatar_delete_$userId', true);
        return false;
      }
    } catch (e) {
      debugPrint('[AuthViewModel] Falha ao remover foto na API, agendada para sync: $e');
      await prefs.setBool('pending_avatar_delete_$userId', true);
      return false;
    }
  }

  Future<void> logout({bool clearDatabase = false}) async {
    await BackgroundLocationService().stopTracking();
    await _authService.signOut(clearDatabase: clearDatabase);
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('availableVehicles');
    await prefs.remove('companyConfig');
    await prefs.remove('fechamentosRdv');
    currentUser = null;
    _availableVehicles = [];
    _companyConfig = {};
    notifyListeners();
  }

  Future<bool> checkAuth() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('accessToken');
      final refreshToken = prefs.getString('refreshToken');

      if ((token != null && token.isNotEmpty) || (refreshToken != null && refreshToken.isNotEmpty)) {
        final userStr = prefs.getString('currentUser');
        if (userStr != null) {
          currentUser = Map<String, dynamic>.from(jsonDecode(userStr));
          if (token != null) currentUser!['accessToken'] = token;
          if (refreshToken != null) currentUser!['refreshToken'] = refreshToken;

          final vehicleStr = prefs.getString('currentVehicle');
          if (vehicleStr != null) {
            currentUser!['veiculo_id'] = jsonDecode(vehicleStr);
          }
          _loadCachedCompanyAndVehicles(prefs);

          final uid = (currentUser!['_id'] ?? currentUser!['id'])?.toString();
          if (uid != null && uid.isNotEmpty) {
            await LocalDatabase.openForUser(uid);
          }

          notifyListeners();
          return true;
        }
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<String?> refreshToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final storedRefreshToken = prefs.getString('refreshToken') ??
          currentUser?['refreshToken'] ??
          currentUser?['refreshtoken'];

      if (storedRefreshToken == null || storedRefreshToken.isEmpty) {
        debugPrint('Nenhum refresh token disponível.');
        return null;
      }

      final result = await _authService.refreshToken(storedRefreshToken);
      if (result != null && result['data']?['user'] != null) {
        final user = Map<String, dynamic>.from(result['data']['user']);
        final newAccessToken = user['accessToken'] ?? user['accesstoken'] ?? '';
        final newRefreshToken = user['refreshToken'] ?? user['refreshtoken'] ?? storedRefreshToken;

        if (newAccessToken.isNotEmpty) {
          user['accessToken'] = newAccessToken;
          user['refreshToken'] = newRefreshToken;
          currentUser = {...?currentUser, ...user};

          await prefs.setString('currentUser', jsonEncode(currentUser));
          await prefs.setString('accessToken', newAccessToken);
          await prefs.setString('refreshToken', newRefreshToken);
          notifyListeners();
          debugPrint('Token JWT renovado com sucesso via Refresh Token!');
          return newAccessToken;
        }
      }
      return null;
    } catch (e) {
      debugPrint('Erro ao renovar token no AuthViewModel: $e');
      return null;
    }
  }

  Future<bool> recoverPassword(String email) async {
    isLoadingRecover = true;
    errorMessage = null;
    notifyListeners();

    try {
      await _authService.recoverPassword(email);
      return true;
    } catch (e) {
      errorMessage = e.toString().replaceAll('Exception: ', '');
      return false;
    } finally {
      isLoadingRecover = false;
      notifyListeners();
    }
  }

  Future<bool> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    isLoadingReset = true;
    errorMessage = null;
    notifyListeners();

    try {
      await _authService.resetPassword(
        token: token,
        newPassword: newPassword,
      );
      return true;
    } catch (e) {
      errorMessage = e.toString().replaceAll('Exception: ', '');
      return false;
    } finally {
      isLoadingReset = false;
      notifyListeners();
    }
  }
}

