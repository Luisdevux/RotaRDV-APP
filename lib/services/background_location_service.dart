// lib/services/background_location_service.dart

import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:isar/isar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../core/database/local_database.dart';
import '../models/ponto_gps_collection.dart';
import 'sync_service.dart';

class RastreamentoPolicy {
  final bool ativo;
  final int intervaloSegundos;
  final int distanciaMinimaMetros;
  final double precisaoMaximaMetros;

  const RastreamentoPolicy({
    this.ativo = true,
    this.intervaloSegundos = 60,
    this.distanciaMinimaMetros = 250,
    this.precisaoMaximaMetros = 100.0,
  });

  factory RastreamentoPolicy.fromConfigMap(Map<String, dynamic>? companyConfig) {
    final raw = companyConfig?['rastreamento'];
    if (raw is! Map) return const RastreamentoPolicy();
    return RastreamentoPolicy(
      ativo: raw['ativo'] != false,
      intervaloSegundos: ((raw['intervalo_segundos'] as num?)?.toInt() ?? 60).clamp(15, 600),
      distanciaMinimaMetros: ((raw['distancia_minima_metros'] as num?)?.toInt() ?? 250).clamp(50, 5000),
      precisaoMaximaMetros: ((raw['precisao_maxima_metros'] as num?)?.toDouble() ?? 100.0).clamp(10.0, 500.0),
    );
  }
}

/// Serviço de captura de geolocalização em segundo plano (Android Foreground Service + iOS Background Location)
/// vinculado estritamente ao ciclo de vida da viagem em andamento, com armazenamento offline-first no Isar.
class BackgroundLocationService {
  static final BackgroundLocationService _instance = BackgroundLocationService._internal();
  factory BackgroundLocationService() => _instance;
  BackgroundLocationService._internal();

  final ValueNotifier<bool> isTrackingNotifier = ValueNotifier<bool>(false);
  final ValueNotifier<int> pontosCapturadosNotifier = ValueNotifier<int>(0);
  final ValueNotifier<String?> statusMessageNotifier = ValueNotifier<String?>(null);

  String? _activeViagemId;
  RastreamentoPolicy? _activePolicy;
  StreamSubscription<Position>? _positionSub;
  DateTime? _lastSavedAt;
  double? _lastSavedLat;
  double? _lastSavedLng;
  Position? _lastKnownPosition;
  DateTime? _lastKnownPositionAt;
  int _pontosDesdeUltimoSync = 0;
  bool _permissaoAutoSolicitada = false;

  String? get activeViagemId => _activeViagemId;
  bool get isTracking => isTrackingNotifier.value;

  /// Calcula distância Haversine em metros entre duas coordenadas WGS84 (testável sem plataforma).
  static double calcularDistanciaMetros(double lat1, double lon1, double lat2, double lon2) {
    const earthRadiusM = 6371008.8;
    double toRad(double deg) => deg * math.pi / 180.0;
    final dLat = toRad(lat2 - lat1);
    final dLon = toRad(lon2 - lon1);
    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(toRad(lat1)) * math.cos(toRad(lat2)) * math.sin(dLon / 2) * math.sin(dLon / 2);
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return earthRadiusM * c;
  }

  /// Decide se uma nova leitura GPS deve ser persistida com base em precisão, intervalo e deslocamento.
  static bool devePersistirLeitura({
    required double latitude,
    required double longitude,
    required double accuracyMeters,
    required DateTime timestamp,
    required RastreamentoPolicy policy,
    double? lastLat,
    double? lastLng,
    DateTime? lastSavedAt,
  }) {
    if (latitude < -90 || latitude > 90 || longitude < -180 || longitude > 180) return false;
    if (accuracyMeters > 0 && accuracyMeters > policy.precisaoMaximaMetros) return false;
    if (lastSavedAt == null || lastLat == null || lastLng == null) return true;

    final elapsedSec = timestamp.difference(lastSavedAt).inSeconds;
    final distM = calcularDistanciaMetros(lastLat, lastLng, latitude, longitude);

    // Persiste se atingiu o deslocamento mínimo OU se já passou o intervalo completo (permite detectar paradas!)
    return distM >= policy.distanciaMinimaMetros || elapsedSec >= policy.intervaloSegundos;
  }

  Future<RastreamentoPolicy> carregarPoliticaEmpresa() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString('companyConfig');
      if (raw != null && raw.isNotEmpty) {
        final map = jsonDecode(raw);
        if (map is Map) {
          return RastreamentoPolicy.fromConfigMap(Map<String, dynamic>.from(map));
        }
      }
    } catch (_) {}
    return const RastreamentoPolicy();
  }

  /// Sincroniza automaticamente o estado do rastreador com a viagem ativa atual.
  /// Inicia quando há viagem `em_andamento` e política ativa; encerra imediatamente quando não há.
  Future<bool> sincronizarComViagemAtiva(
    String? viagemAtivaUuid, {
    bool solicitarPermissao = false,
    bool abrirConfiguracoesSeNecessario = false,
  }) async {
    if (viagemAtivaUuid == null || viagemAtivaUuid.isEmpty) {
      await stopTracking();
      return false;
    }

    final policy = await carregarPoliticaEmpresa();
    if (!policy.ativo) {
      await stopTracking();
      statusMessageNotifier.value = 'Rastreamento GPS desativado pela empresa.';
      return false;
    }

    if (isTracking &&
        _activeViagemId == viagemAtivaUuid &&
        _activePolicy != null &&
        _activePolicy!.intervaloSegundos == policy.intervaloSegundos &&
        _activePolicy!.distanciaMinimaMetros == policy.distanciaMinimaMetros &&
        _activePolicy!.precisaoMaximaMetros == policy.precisaoMaximaMetros) {
      return true;
    }

    final deveSolicitar = abrirConfiguracoesSeNecessario
        ? solicitarPermissao
        : (solicitarPermissao && !_permissaoAutoSolicitada);
    if (deveSolicitar) {
      _permissaoAutoSolicitada = true;
    }

    return startTracking(
      viagemAtivaUuid,
      policy: policy,
      solicitarPermissao: deveSolicitar,
      abrirConfiguracoesSeNecessario: abrirConfiguracoesSeNecessario,
    );
  }

  Future<bool> _garantirPermissao({
    required bool solicitar,
    bool abrirConfiguracoesSeNecessario = false,
  }) async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        statusMessageNotifier.value = 'GPS do aparelho desativado. Ative a localização do celular.';
        if (abrirConfiguracoesSeNecessario) {
          await Geolocator.openLocationSettings();
        }
        return false;
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied && solicitar) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.deniedForever) {
        statusMessageNotifier.value =
            'Permissão de localização bloqueada. Libere nas configurações do app.';
        if (abrirConfiguracoesSeNecessario) {
          await Geolocator.openAppSettings();
        }
        return false;
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.unableToDetermine) {
        statusMessageNotifier.value = 'Permissão de localização não concedida.';
        return false;
      }

      statusMessageNotifier.value = null;
      return true;
    } catch (e) {
      debugPrint('[BackgroundLocationService] Erro ao verificar permissão GPS: $e');
      return false;
    }
  }

  Future<bool> startTracking(
    String viagemId, {
    RastreamentoPolicy? policy,
    bool solicitarPermissao = true,
    bool abrirConfiguracoesSeNecessario = false,
  }) async {
    final effectivePolicy = policy ?? await carregarPoliticaEmpresa();
    if (!effectivePolicy.ativo) {
      await stopTracking();
      return false;
    }

    final permitted = await _garantirPermissao(
      solicitar: solicitarPermissao,
      abrirConfiguracoesSeNecessario: abrirConfiguracoesSeNecessario,
    );
    if (!permitted) return false;

    await stopTracking();
    _activeViagemId = viagemId;
    _activePolicy = effectivePolicy;
    _lastSavedAt = null;
    _lastSavedLat = null;
    _lastSavedLng = null;
    _pontosDesdeUltimoSync = 0;

    final LocationSettings settings = _buildPlatformSettings(effectivePolicy);

    try {
      // Atualiza contador inicial com pontos pendentes da viagem
      final count = await LocalDatabase.isar.pontoGpsCollections
          .filter()
          .viagemIdEqualTo(viagemId)
          .count();
      pontosCapturadosNotifier.value = count;
    } catch (_) {}

    _positionSub = Geolocator.getPositionStream(locationSettings: settings).listen(
      (position) async {
        _lastKnownPosition = position;
        _lastKnownPositionAt = DateTime.now();
        await _processarPosicao(viagemId, position, effectivePolicy);
      },
      onError: (Object error) {
        debugPrint('[BackgroundLocationService] Erro no stream GPS: $error');
      },
      cancelOnError: false,
    );

    isTrackingNotifier.value = true;
    debugPrint(
      '[BackgroundLocationService] Rastreamento iniciado para viagem $viagemId '
      '(intervalo=${effectivePolicy.intervaloSegundos}s, dist=${effectivePolicy.distanciaMinimaMetros}m).',
    );
    return true;
  }

  LocationSettings _buildPlatformSettings(RastreamentoPolicy policy) {
    if (defaultTargetPlatform == TargetPlatform.android) {
      return AndroidSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: policy.distanciaMinimaMetros,
        intervalDuration: Duration(seconds: policy.intervaloSegundos),
        foregroundNotificationConfig: const ForegroundNotificationConfig(
          notificationTitle: 'RotaRDV — Auditoria de rota ativa',
          notificationText: 'Registrando telemetria GPS da viagem em andamento (offline-first).',
          enableWakeLock: false,
          setOngoing: true,
        ),
      );
    }
    if (defaultTargetPlatform == TargetPlatform.iOS || defaultTargetPlatform == TargetPlatform.macOS) {
      return AppleSettings(
        accuracy: LocationAccuracy.high,
        activityType: ActivityType.automotiveNavigation,
        distanceFilter: policy.distanciaMinimaMetros,
        pauseLocationUpdatesAutomatically: false,
        allowBackgroundLocationUpdates: true,
        showBackgroundLocationIndicator: true,
      );
    }
    return LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: policy.distanciaMinimaMetros,
    );
  }

  Future<void> _processarPosicao(String viagemId, Position pos, RastreamentoPolicy policy) async {
    final capturedAt = pos.timestamp;
    final ok = devePersistirLeitura(
      latitude: pos.latitude,
      longitude: pos.longitude,
      accuracyMeters: pos.accuracy,
      timestamp: capturedAt,
      policy: policy,
      lastLat: _lastSavedLat,
      lastLng: _lastSavedLng,
      lastSavedAt: _lastSavedAt,
    );
    if (!ok) return;

    try {
      final speedKmh = pos.speed >= 0 ? double.parse((pos.speed * 3.6).toStringAsFixed(1)) : null;
      final ponto = PontoGpsCollection()
        ..uuid = const Uuid().v4()
        ..viagemId = viagemId
        ..latitude = pos.latitude
        ..longitude = pos.longitude
        ..precisao = pos.accuracy >= 0 ? double.parse(pos.accuracy.toStringAsFixed(1)) : null
        ..velocidadeKmh = speedKmh
        ..altitude = pos.altitude.isFinite ? double.parse(pos.altitude.toStringAsFixed(1)) : null
        ..heading = (pos.heading >= 0 && pos.heading <= 360) ? double.parse(pos.heading.toStringAsFixed(1)) : null
        ..capturadoEm = capturedAt.toUtc()
        ..statusSincronizacao = 'criado';

      final isar = LocalDatabase.isar;
      await isar.writeTxn(() => isar.pontoGpsCollections.put(ponto));

      _lastSavedAt = capturedAt;
      _lastSavedLat = pos.latitude;
      _lastSavedLng = pos.longitude;
      _pontosDesdeUltimoSync += 1;
      pontosCapturadosNotifier.value += 1;

      if (_pontosDesdeUltimoSync >= 20 && !SyncService().isSyncing) {
        _pontosDesdeUltimoSync = 0;
        SyncService().syncAll(maxRetries: 1);
      }
    } catch (e) {
      debugPrint('[BackgroundLocationService] Falha ao gravar ponto GPS no Isar: $e');
    }
  }

  /// Captura coordenada atual de forma não-bloqueante para carimbar despesas (sem abrir popup de permissão).
  Future<({double latitude, double longitude, double? precisao})?> capturarPosicaoRapida() async {
    try {
      if (_lastKnownPosition != null &&
          _lastKnownPositionAt != null &&
          DateTime.now().difference(_lastKnownPositionAt!).inMinutes < 5) {
        return (
          latitude: _lastKnownPosition!.latitude,
          longitude: _lastKnownPosition!.longitude,
          precisao: _lastKnownPosition!.accuracy >= 0 ? _lastKnownPosition!.accuracy : null,
        );
      }

      final permission = await Geolocator.checkPermission();
      if (permission != LocationPermission.always && permission != LocationPermission.whileInUse) {
        return null;
      }

      final last = await Geolocator.getLastKnownPosition();
      if (last != null) {
        return (
          latitude: last.latitude,
          longitude: last.longitude,
          precisao: last.accuracy >= 0 ? last.accuracy : null,
        );
      }

      final current = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 3),
        ),
      );
      _lastKnownPosition = current;
      _lastKnownPositionAt = DateTime.now();
      return (
        latitude: current.latitude,
        longitude: current.longitude,
        precisao: current.accuracy >= 0 ? current.accuracy : null,
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> stopTracking() async {
    await _positionSub?.cancel();
    _positionSub = null;
    _activeViagemId = null;
    _activePolicy = null;
    _lastSavedAt = null;
    _lastSavedLat = null;
    _lastSavedLng = null;
    _pontosDesdeUltimoSync = 0;
    if (isTrackingNotifier.value) {
      isTrackingNotifier.value = false;
    }
    pontosCapturadosNotifier.value = 0;
  }
}
