// lib/services/sync_service.dart

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:isar/isar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/database/local_database.dart';
import '../core/network/dio_client.dart';
import '../models/despesa_collection.dart';
import '../models/jornada_diaria_collection.dart';
import '../models/ponto_gps_collection.dart';
import '../models/rota_meta_collection.dart';
import '../models/viagem_collection.dart';
import 'package:path_provider/path_provider.dart';
import 'storage_cleaner_service.dart';
import 'sync_batch_helper.dart';
import '../core/widgets/app_avatar.dart';

class PendingSyncSummary {
  final int viagensPendentes;
  final int despesasPendentes;
  final int fotosPendentes;
  final int jornadasPendentes;
  final int pontosGpsPendentes;
  final int itensComErroValidacao;

  const PendingSyncSummary({
    required this.viagensPendentes,
    required this.despesasPendentes,
    required this.fotosPendentes,
    this.jornadasPendentes = 0,
    this.pontosGpsPendentes = 0,
    this.itensComErroValidacao = 0,
  });

  int get totalPendencias =>
      viagensPendentes + despesasPendentes + fotosPendentes + jornadasPendentes + pontosGpsPendentes;
  bool get hasPending => totalPendencias > 0;
}

class SyncState {
  final bool isSyncing;
  final int currentAttempt;
  final int maxRetries;
  final bool? lastSyncSuccess;

  const SyncState({
    this.isSyncing = false,
    this.currentAttempt = 0,
    this.maxRetries = 3,
    this.lastSyncSuccess,
  });
}

// Localiza ou recupera o arquivo físico de comprovante para uma despesa com correspondência estrita por UUID (sem inferências aleatórias)
Future<String?> resolverOuRecuperarFotoLocal(String despesaUuid, String? caminhoAtual) async {
  try {
    // 1 Se já tem caminho e o arquivo existe fisicamente no aparelho, mantém ele
    if (caminhoAtual != null && caminhoAtual.isNotEmpty) {
      final f = File(caminhoAtual);
      if (await f.exists()) return caminhoAtual;
    }

    final appDir = await getApplicationDocumentsDirectory();
    final comprovantesDir = Directory('${appDir.path}/comprovantes');
    if (!await comprovantesDir.exists()) {
      await comprovantesDir.create(recursive: true);
    }

    // 2 Procura pelo nome padronizado vinculado ao UUID da despesa na pasta permanente
    final arquivoPorUuid = File('${comprovantesDir.path}/comprovante_$despesaUuid.jpg');
    if (await arquivoPorUuid.exists()) {
      debugPrint('[AutoRecovery] Foto encontrada pelo UUID da despesa: ${arquivoPorUuid.path}');
      return arquivoPorUuid.path;
    }

    // 3 Procura por qualquer arquivo na pasta comprovantes contendo o UUID
    final entries = await comprovantesDir.list().toList();
    final files = entries.whereType<File>().toList();
    for (var f in files) {
      if (f.path.contains(despesaUuid)) {
        debugPrint('[AutoRecovery] Foto encontrada por correspondência de UUID: ${f.path}');
        return f.path;
      }
    }
  } catch (e) {
    debugPrint('[AutoRecovery] Erro ao tentar recuperar foto local por UUID: $e');
  }
  return null;
}

class SyncService {
  // Singleton
  static final SyncService _instance = SyncService._internal();
  factory SyncService() => _instance;
  SyncService._internal();

  // Notificador reativo que informa em tempo real se há uma sincronização em andamento
  final ValueNotifier<bool> isSyncingNotifier = ValueNotifier<bool>(false);
  // Notificador detalhado com número da tentativa atual e resultado do ciclo
  final ValueNotifier<SyncState> syncStateNotifier = ValueNotifier<SyncState>(const SyncState());

  bool get isSyncing => isSyncingNotifier.value;

  void _updateSyncState({
    required bool isSyncing,
    int currentAttempt = 0,
    int maxRetries = 3,
    bool? lastSyncSuccess,
  }) {
    if (isSyncingNotifier.value != isSyncing) {
      isSyncingNotifier.value = isSyncing;
    }
    syncStateNotifier.value = SyncState(
      isSyncing: isSyncing,
      currentAttempt: currentAttempt,
      maxRetries: maxRetries,
      lastSyncSuccess: lastSyncSuccess,
    );
  }

  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  
  // Notificador reativo de eventos de sincronização para atualizar as telas da UI
  final ValueNotifier<int> syncEventNotifier = ValueNotifier<int>(0);

  // Inicializa o listener de conectividade do aparelho.
  // Sempre que o aparelho voltar a ter rede (Wi-Fi ou Dados Móveis), dispara automaticamente o syncAll.
  void initConnectivityListener() {
    _connectivitySubscription?.cancel();
    _connectivitySubscription = Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> results) async {
      final isOffline = results.contains(ConnectivityResult.none) || results.isEmpty;
      if (!isOffline) {
        final prefs = await SharedPreferences.getInstance();
        final token = prefs.getString('token');
        if (token == null || token.isEmpty) {
          return;
        }
        debugPrint('[SyncService] Conexão com a internet restabelecida! Aguardando estabilização para sincronizar...');
        // Aguarda 1 segundo para garantir que a interface de rede do dispositivo estabilizou
        await Future.delayed(const Duration(milliseconds: 1000));
        syncAll();
      }
    });
    debugPrint('[SyncService] Listener de conectividade inicializado com sucesso.');
  }

  // Cancela o listener de conectividade
  void dispose() {
    _connectivitySubscription?.cancel();
    _connectivitySubscription = null;
  }

  // Executa o ciclo completo de sincronização (Push -> Pull) com política de até [maxRetries] tentativas
  // Se não conseguir conectar após as tentativas, os dados locais são mantidos sem percas e o sync aguarda o próximo ciclo
  Future<bool> syncAll({int maxRetries = 3}) async {
    if (isSyncing) {
      debugPrint('[SyncService] Sincronização já está em andamento. Ignorando chamada concorrente.');
      return false;
    }

    int attempt = 0;
    bool success = false;
    _updateSyncState(
      isSyncing: true,
      currentAttempt: 1,
      maxRetries: maxRetries,
    );

    try {
      while (attempt < maxRetries && !success) {
        attempt++;
        _updateSyncState(
          isSyncing: true,
          currentAttempt: attempt,
          maxRetries: maxRetries,
        );
        try {
          debugPrint('[SyncService] Iniciando ciclo de sincronização (Tentativa $attempt/$maxRetries)...');
          
          // PUSH: Envia tudo que foi criado/editado/deletado localmente para o backend
          await pushSync();
          
          // PULL: Baixa as alterações e novidades da nuvem
          await pullSync();

          // Exclusão de fotos antigas: Limpa fotos locais de viagens concluídas há mais de 15 dias tiradas no app
          await StorageCleanerService().purgeOldSyncedPhotos();

          success = true;
          final pendingSummary = await getPendingSyncSummary();
          if (pendingSummary.hasPending) {
            debugPrint('[SyncService] Ciclo de sincronização finalizado. Há ${pendingSummary.totalPendencias} item(ns) pendente(s).');
          } else {
            debugPrint('[SyncService] Sincronização concluída com sucesso na tentativa $attempt!');
          }
          syncEventNotifier.value++;
        } catch (e) {
          debugPrint('[SyncService] Erro na tentativa $attempt/$maxRetries de sincronização: $e');
          final errStr = e.toString();
          final isAuthError = errStr.contains('498') ||
              errStr.contains('401') ||
              errStr.contains('token') ||
              errStr.contains('Token') ||
              DioClient.isSessionExpired;

          if (isAuthError) {
            debugPrint('[SyncService] Sessão expirada/token inválido detectado. Abortando tentativas adicionais até o motorista se reautenticar.');
            break;
          }

          if (attempt < maxRetries) {
            // Delay antes da próxima tentativa para visualização clara e estabilização de rede
            const waitDuration = Duration(milliseconds: 1200);
            debugPrint('[SyncService] Aguardando ${waitDuration.inMilliseconds}ms antes de tentar novamente...');
            await Future.delayed(waitDuration);
          } else {
            // Mantém a última tentativa visível brevemente na barra antes de encerrar o ciclo
            if (maxRetries > 1) {
              await Future.delayed(const Duration(milliseconds: 1000));
            }
            debugPrint('[SyncService] Atingido o limite de $maxRetries tentativas. Dados locais mantidos seguros no Isar. Aguardando novo sinal de rede.');
          }
        }
      }
    } finally {
      _updateSyncState(
        isSyncing: false,
        currentAttempt: attempt,
        maxRetries: maxRetries,
        lastSyncSuccess: success,
      );
    }

    return success;
  }

  // Resumo detalhado de todas as pendências de sincronização locais
  Future<PendingSyncSummary> getPendingSyncSummary() async {
    final isar = LocalDatabase.isar;

    final viagensParaSincronizar = await isar.viagemCollections
        .filter()
        .group((q) => q
            .statusSincronizacaoEqualTo('criado')
            .or()
            .statusSincronizacaoEqualTo('editado')
            .or()
            .statusSincronizacaoEqualTo('deletado'))
        .count();

    final despesasParaSincronizar = await isar.despesaCollections
        .filter()
        .group((q) => q
            .statusSincronizacaoEqualTo('criado')
            .or()
            .statusSincronizacaoEqualTo('deletado'))
        .count();

    final viagensComErro = await isar.viagemCollections
        .filter()
        .statusSincronizacaoEqualTo('erro_validacao')
        .count();
    final despesasComErro = await isar.despesaCollections
        .filter()
        .statusSincronizacaoEqualTo('erro_validacao')
        .count();

    final jornadasParaSincronizar = await isar.jornadaDiariaCollections
        .filter()
        .group((q) => q
            .statusSincronizacaoEqualTo('criado')
            .or()
            .statusSincronizacaoEqualTo('editado')
            .or()
            .statusSincronizacaoEqualTo('deletado'))
        .count();
    final jornadasComErro = await isar.jornadaDiariaCollections
        .filter()
        .statusSincronizacaoEqualTo('erro_validacao')
        .count();

    final fotosPendentes = await isar.despesaCollections
        .filter()
        .fotoAnexoLocalPathIsNotNull()
        .and()
        .not()
        .fotoAnexoLocalPathEqualTo('')
        .and()
        .group((q) => q.fotoAnexoUrlIsNull().or().fotoAnexoUrlEqualTo(''))
        .and()
        .not()
        .statusSincronizacaoEqualTo('deletado')
        .and()
        .not()
        .statusSincronizacaoEqualTo('erro_validacao')
        .count();

    final pontosGpsPendentes = await isar.pontoGpsCollections
        .filter()
        .statusSincronizacaoEqualTo('criado')
        .count();

    return PendingSyncSummary(
      viagensPendentes: viagensParaSincronizar,
      despesasPendentes: despesasParaSincronizar,
      fotosPendentes: fotosPendentes,
      jornadasPendentes: jornadasParaSincronizar,
      pontosGpsPendentes: pontosGpsPendentes,
      itensComErroValidacao: viagensComErro + despesasComErro + jornadasComErro,
    );
  }

  // Verifica se há registros locais ou fotos pendentes de envio para a API
  Future<bool> hasPendingSync() async {
    final summary = await getPendingSyncSummary();
    return summary.hasPending;
  }

  // Envia alterações locais e fotos de comprovantes para a nuvem (Garage)
  Future<void> pushSync() async {
    final isar = LocalDatabase.isar;

    // Não reenvia automaticamente registros em 'erro_validacao' para evitar loop infinito de rejeições
    final viagensParaSincronizar = await isar.viagemCollections
        .filter()
        .group((q) => q
            .statusSincronizacaoEqualTo('criado')
            .or()
            .statusSincronizacaoEqualTo('editado')
            .or()
            .statusSincronizacaoEqualTo('deletado'))
        .findAll();

    // Despesas são imutáveis após o lançamento (motoristas não possuem permissão de edição).
    // Apenas registros criados ou deletados pendentes de envio são processados no lote
    final despesasParaSincronizar = await isar.despesaCollections
        .filter()
        .group((q) => q
            .statusSincronizacaoEqualTo('criado')
            .or()
            .statusSincronizacaoEqualTo('deletado'))
        .findAll();

    final jornadasParaSincronizar = await isar.jornadaDiariaCollections
        .filter()
        .group((q) => q
            .statusSincronizacaoEqualTo('criado')
            .or()
            .statusSincronizacaoEqualTo('editado')
            .or()
            .statusSincronizacaoEqualTo('deletado'))
        .findAll();

    final pontosGpsParaSincronizar = await isar.pontoGpsCollections
        .filter()
        .statusSincronizacaoEqualTo('criado')
        .sortByCapturadoEm()
        .findAll();

    // 1 Envia registros em lotes <= 90 KiB com fatiamento adaptativo automático em HTTP 413
    // Ordem topológica estrita: viagens -> despesas -> jornadas -> pontos_gps
    if (viagensParaSincronizar.isNotEmpty ||
        despesasParaSincronizar.isNotEmpty ||
        jornadasParaSincronizar.isNotEmpty ||
        pontosGpsParaSincronizar.isNotEmpty) {
      debugPrint(
        '[SyncService] Enviando em lotes: ${viagensParaSincronizar.length} viagem(ns), '
        '${despesasParaSincronizar.length} despesa(s), ${jornadasParaSincronizar.length} jornada(s) '
        'e ${pontosGpsParaSincronizar.length} ponto(s) GPS...',
      );

      List<dynamic>? decodeJsonList(String? raw) {
        if (raw == null || raw.trim().isEmpty) return null;
        try {
          final parsed = jsonDecode(raw);
          return parsed is List ? parsed : null;
        } catch (_) {
          return null;
        }
      }

      Future<SyncBatchHttpResult> postPushChunk(Map<String, dynamic> chunkPayload) async {
        final response = await DioClient.post('/sync/push', body: chunkPayload);
        final status = response.statusCode ?? 500;
        Map<String, dynamic>? parsedBody;
        try {
          if (response.data is Map) {
            parsedBody = Map<String, dynamic>.from(response.data as Map);
          } else if (response.body.isNotEmpty) {
            final decoded = jsonDecode(response.body);
            if (decoded is Map) parsedBody = Map<String, dynamic>.from(decoded);
          }
        } catch (_) {}

        final maxBytesHeader = int.tryParse(response.headers.value('x-sync-max-bytes') ?? '');
        return SyncBatchHttpResult(
          statusCode: status,
          bodyMap: parsedBody,
          serverMaxBytes: maxBytesHeader,
          rawBody: response.body,
        );
      }

      // 1.1 Viagens
      if (viagensParaSincronizar.isNotEmpty) {
        final mapViagens = {for (final v in viagensParaSincronizar) v.uuid: v};
        final serializedViagens = viagensParaSincronizar.map((v) => <String, dynamic>{
              '_id': v.uuid,
              if (v.veiculoId != null && v.veiculoId!.isNotEmpty) 'veiculo_id': v.veiculoId,
              'origem': {
                'cidade': v.origemCidade,
                'estado': v.origemEstado,
                if (v.origemLocalNome != null && v.origemLocalNome!.trim().isNotEmpty)
                  'local_nome': v.origemLocalNome!.trim(),
              },
              if (v.pontoIntermediarioNome != null && v.pontoIntermediarioNome!.trim().isNotEmpty)
                'ponto_intermediario': {'nome': v.pontoIntermediarioNome!.trim()},
              'destino': {
                'cidade': v.destinoCidade,
                'estado': v.destinoEstado,
                if (v.destinoLocalNome != null && v.destinoLocalNome!.trim().isNotEmpty)
                  'local_nome': v.destinoLocalNome!.trim(),
              },
              if (v.regimeCarga != null && v.regimeCarga!.isNotEmpty) 'regime_carga': v.regimeCarga,
              if (v.capacidadeUtilizada != null) 'capacidade_utilizada': v.capacidadeUtilizada,
              if (v.unidadeCarga != null && v.unidadeCarga!.isNotEmpty) 'unidade_carga': v.unidadeCarga,
              if (v.localKmAnterior != null && v.localKmAnterior!.trim().isNotEmpty)
                'local_km_anterior': v.localKmAnterior!.trim(),
              if (v.descricao != null && v.descricao!.trim().isNotEmpty) 'descricao': v.descricao!.trim(),
              if (decodeJsonList(v.trechosJson) != null) 'trechos': decodeJsonList(v.trechosJson),
              if (v.rotaMetaId != null && v.rotaMetaId!.isNotEmpty) 'rota_meta_id': v.rotaMetaId,
              if (v.valorAdiantamento != null && v.valorAdiantamento! > 0) 'valor_adiantamento': v.valorAdiantamento,
              'km_inicial': v.kmInicial,
              'km_final': v.kmFinal,
              'data_inicio': v.dataInicio.toUtc().toIso8601String(),
              'data_fim': v.dataFim?.toUtc().toIso8601String(),
              'status': (v.status == 'concluida' || v.status == 'concluída')
                  ? 'concluída'
                  : (v.status == 'cancelada' ? 'cancelada' : 'em_andamento'),
              'is_deleted': v.statusSincronizacao == 'deletado',
            }).toList();

        await SyncBatchHelper.sendAdaptiveChunks(
          entityKey: 'viagens',
          items: serializedViagens,
          sender: postPushChunk,
          onBatchCommitted: (acceptedIds, rejectedReasons) async {
            await isar.writeTxn(() async {
              for (final id in rejectedReasons.keys) {
                final v = mapViagens[id];
                if (v == null) continue;
                v.statusSincronizacao = 'erro_validacao';
                v.motivoErroValidacao = rejectedReasons[id];
                await isar.viagemCollections.put(v);
              }
              for (final id in acceptedIds) {
                final v = mapViagens[id];
                if (v == null) continue;
                if (v.statusSincronizacao == 'deletado') {
                  await isar.viagemCollections.delete(v.id);
                } else {
                  v.statusSincronizacao = 'sincronizado';
                  v.motivoErroValidacao = null;
                  await isar.viagemCollections.put(v);
                }
              }
            });
          },
        );
      }

      // 1.2 Despesas
      if (despesasParaSincronizar.isNotEmpty) {
        final mapDespesas = {for (final d in despesasParaSincronizar) d.uuid: d};
        final serializedDespesas = despesasParaSincronizar.map((d) => <String, dynamic>{
              '_id': d.uuid,
              'viagem_id': d.viagemId,
              'tipo': d.tipo,
              'valor_total': d.valorTotal,
              'data': d.data.toUtc().toIso8601String(),
              'local': d.local,
              if (d.numeroNota != null && d.numeroNota!.trim().isNotEmpty) 'numero_nota': d.numeroNota!.trim(),
              if (d.chaveNfe != null && d.chaveNfe!.trim().isNotEmpty) 'chave_nfe': d.chaveNfe!.trim(),
              if (d.cnpjFornecedor != null && d.cnpjFornecedor!.trim().isNotEmpty)
                'cnpj_fornecedor': d.cnpjFornecedor!.trim(),
              if (d.origemLeitura != null && d.origemLeitura!.trim().isNotEmpty) 'origem_leitura': d.origemLeitura,
              if (d.latitude != null && d.longitude != null)
                'localizacao': {
                  'latitude': d.latitude,
                  'longitude': d.longitude,
                  if (d.precisaoGps != null) 'precisao': d.precisaoGps,
                },
              'descricao': d.descricao,
              'litros': d.litros,
              'valor_litro': d.valorLitro,
              'tipo_combustivel': d.tipoCombustivel,
              'km_atual': d.kmAtual,
              if (d.tanqueCheio != null) 'tanque_cheio': d.tanqueCheio,
              if (d.tipoRefeicao != null && d.tipoRefeicao!.trim().isNotEmpty) 'tipo_refeicao': d.tipoRefeicao!.trim(),
              if (d.oficinaNome != null && d.oficinaNome!.trim().isNotEmpty) 'oficina_nome': d.oficinaNome!.trim(),
              if (d.pracaNome != null && d.pracaNome!.trim().isNotEmpty) 'praca_nome': d.pracaNome!.trim(),
              'pago_pelo_motorista': d.pagoPeloMotorista == true,
              'is_deleted': d.statusSincronizacao == 'deletado',
            }).toList();

        await SyncBatchHelper.sendAdaptiveChunks(
          entityKey: 'despesas',
          items: serializedDespesas,
          sender: postPushChunk,
          onBatchCommitted: (acceptedIds, rejectedReasons) async {
            await isar.writeTxn(() async {
              for (final id in rejectedReasons.keys) {
                final d = mapDespesas[id];
                if (d == null) continue;
                d.statusSincronizacao = 'erro_validacao';
                d.motivoErroValidacao = rejectedReasons[id];
                await isar.despesaCollections.put(d);
              }
              for (final id in acceptedIds) {
                final d = mapDespesas[id];
                if (d == null) continue;
                if (d.statusSincronizacao == 'deletado') {
                  await isar.despesaCollections.delete(d.id);
                } else {
                  d.statusSincronizacao = 'sincronizado';
                  d.motivoErroValidacao = null;
                  await isar.despesaCollections.put(d);
                }
              }
            });
          },
        );
      }

      // 1.3 Jornadas Diárias (RDV)
      if (jornadasParaSincronizar.isNotEmpty) {
        final mapJornadas = {for (final j in jornadasParaSincronizar) j.uuid: j};
        final serializedJornadas = jornadasParaSincronizar.map((j) => <String, dynamic>{
              '_id': j.uuid,
              'data_referencia': j.dataReferencia,
              'tipo_dia': j.tipoDia,
              if (j.cidadeFolga != null) 'cidade_folga': j.cidadeFolga,
              if (j.veiculoId != null) 'veiculo_id': j.veiculoId,
              if (j.viagemId != null) 'viagem_id': j.viagemId,
              'inicio_jornada': {
                'local': j.inicioLocal ?? '',
                'hora': j.inicioHora ?? '',
                'km': j.inicioKm,
              },
              'refeicao': {
                'hora_inicio': j.refeicaoInicio ?? '',
                'hora_termino': j.refeicaoTermino ?? '',
              },
              'pernoite': {
                'local': j.pernoiteLocal ?? '',
                'hora_inicio': j.pernoiteHora ?? '',
                'km': j.pernoiteKm,
              },
              'tempo_espera': decodeJsonList(j.tempoEsperaJson) ?? [],
              'eventos': decodeJsonList(j.eventosJson) ?? [],
              'ocorrencias': decodeJsonList(j.ocorrenciasJson) ?? [],
              'observacoes': j.observacoes ?? '',
              'is_deleted': j.statusSincronizacao == 'deletado',
            }).toList();

        await SyncBatchHelper.sendAdaptiveChunks(
          entityKey: 'jornadas',
          items: serializedJornadas,
          sender: postPushChunk,
          onBatchCommitted: (acceptedIds, rejectedReasons) async {
            await isar.writeTxn(() async {
              for (final id in rejectedReasons.keys) {
                final j = mapJornadas[id];
                if (j == null) continue;
                j.statusSincronizacao = 'erro_validacao';
                j.motivoErroValidacao = rejectedReasons[id];
                await isar.jornadaDiariaCollections.put(j);
              }
              for (final id in acceptedIds) {
                final j = mapJornadas[id];
                if (j == null) continue;
                if (j.statusSincronizacao == 'deletado') {
                  await isar.jornadaDiariaCollections.delete(j.id);
                } else {
                  j.statusSincronizacao = 'sincronizado';
                  j.motivoErroValidacao = null;
                  await isar.jornadaDiariaCollections.put(j);
                }
              }
            });
          },
        );
      }

      // 1.4 Pontos GPS de auditoria de rota
      if (pontosGpsParaSincronizar.isNotEmpty) {
        final mapPontos = {for (final p in pontosGpsParaSincronizar) p.uuid: p};
        final serializedPontos = pontosGpsParaSincronizar.map((p) => <String, dynamic>{
              '_id': p.uuid,
              'viagem_id': p.viagemId,
              'latitude': p.latitude,
              'longitude': p.longitude,
              if (p.precisao != null) 'precisao': p.precisao,
              if (p.velocidadeKmh != null) 'velocidade_kmh': p.velocidadeKmh,
              if (p.altitude != null) 'altitude': p.altitude,
              if (p.heading != null) 'heading': p.heading,
              'capturado_em': p.capturadoEm.toUtc().toIso8601String(),
            }).toList();

        await SyncBatchHelper.sendAdaptiveChunks(
          entityKey: 'pontos_gps',
          items: serializedPontos,
          sender: postPushChunk,
          onBatchCommitted: (acceptedIds, rejectedReasons) async {
            await isar.writeTxn(() async {
              for (final id in rejectedReasons.keys) {
                final p = mapPontos[id];
                if (p == null) continue;
                p.statusSincronizacao = 'erro_validacao';
                await isar.pontoGpsCollections.put(p);
              }
              for (final id in acceptedIds) {
                final p = mapPontos[id];
                if (p == null) continue;
                // Remove ponto local após confirmação no servidor para manter Isar enxuto
                await isar.pontoGpsCollections.delete(p.id);
              }
            });
          },
        );
      }
    }

    // 2 Upload de Fotos/Comprovantes pendentes para o Storage (Garage)
    // Filtra exclusivamente despesas que de fato possuem anexo local salvo (Item 2.1)
    final despesasSemFotoRemota = await isar.despesaCollections
        .filter()
        .fotoAnexoLocalPathIsNotNull()
        .and()
        .not()
        .fotoAnexoLocalPathEqualTo('')
        .and()
        .group((q) => q.fotoAnexoUrlIsNull().or().fotoAnexoUrlEqualTo(''))
        .and()
        .not()
        .statusSincronizacaoEqualTo('deletado')
        .and()
        .not()
        .statusSincronizacaoEqualTo('erro_validacao')
        .findAll();

    Object? transientUploadError;

    if (despesasSemFotoRemota.isNotEmpty) {
      debugPrint('[SyncService] Verificando fotos pendentes para ${despesasSemFotoRemota.length} despesa(s)...');

      for (var d in despesasSemFotoRemota) {
        if (d.fotoAnexoLocalPath == null || d.fotoAnexoLocalPath!.isEmpty || !await File(d.fotoAnexoLocalPath!).exists()) {
          final recuperado = await resolverOuRecuperarFotoLocal(d.uuid, d.fotoAnexoLocalPath);
          if (recuperado != null) {
            d.fotoAnexoLocalPath = recuperado;
            await isar.writeTxn(() async {
              await isar.despesaCollections.put(d);
            });
          } else {
            continue;
          }
        }
        final file = File(d.fotoAnexoLocalPath!);
        if (!await file.exists()) continue;

        try {
          final uploadRes = await DioClient.uploadFile(
            '/despesas/${d.uuid}/foto',
            file: file,
            fieldName: 'comprovante',
          );

          if (uploadRes.statusCode == 200 || uploadRes.statusCode == 201) {
            final uploadJson = jsonDecode(uploadRes.body);
            final url = uploadJson['data']?['url'] ??
                uploadJson['data']?['foto_anexo'] ??
                uploadJson['data']?['fileUrl'] ??
                uploadJson['data']?['link'];

            if (url != null && url.toString().isNotEmpty) {
              await isar.writeTxn(() async {
                d.fotoAnexoUrl = url.toString();
                d.statusSincronizacao = 'sincronizado';
                await isar.despesaCollections.put(d);
              });
              debugPrint('[SyncService] Comprovante da despesa ${d.uuid} salvo no Garage com sucesso: $url');
            }
          } else {
            debugPrint('[SyncService] Falha ao enviar comprovante da despesa ${d.uuid} (${uploadRes.statusCode}): ${uploadRes.body}');
            if ((uploadRes.statusCode ?? 0) >= 500) {
              transientUploadError ??= Exception('Falha temporária no upload do comprovante (${uploadRes.statusCode})');
            }
          }
        } catch (e) {
          debugPrint('[SyncService] Erro durante o upload do comprovante da despesa ${d.uuid}: $e');
          transientUploadError ??= e;
        }
      }
    }

    // 3 Upload ou exclusão pendente de foto de perfil do motorista
    try {
      final prefs = await SharedPreferences.getInstance();
      final userStr = prefs.getString('currentUser');
      if (userStr != null) {
        final userData = jsonDecode(userStr);
        final userId = (userData['_id'] ?? userData['id'])?.toString();
        if (userId != null && userId.isNotEmpty) {
          // Pendência de upload
          final pendingAvatarPath = prefs.getString('pending_avatar_upload_$userId');
          if (pendingAvatarPath != null && await File(pendingAvatarPath).exists()) {
            debugPrint('[SyncService] Enviando foto de perfil pendente do usuário $userId...');
            final uploadRes = await DioClient.uploadFile(
              '/usuarios/$userId/foto',
              file: File(pendingAvatarPath),
              fieldName: 'file',
            );
            if (uploadRes.statusCode == 200 || uploadRes.statusCode == 201) {
              await prefs.remove('pending_avatar_upload_$userId');
              final resData = uploadRes.data is Map ? uploadRes.data : jsonDecode(uploadRes.body);
              final newUrl = resData?['data']?['dados']?['foto_perfil'] ??
                  resData?['dados']?['foto_perfil'] ??
                  resData?['data']?['foto_perfil'];
              if (newUrl != null) {
                userData['foto_perfil'] = newUrl.toString();
                await prefs.setString('currentUser', jsonEncode(userData));
                AvatarCacheService.notifyAvatarChanged();
              }
              debugPrint('[SyncService] Foto de perfil enviada com sucesso no ciclo de sincronização.');
            } else if ((uploadRes.statusCode ?? 0) >= 500) {
              transientUploadError ??= Exception('Falha temporária no upload da foto de perfil (${uploadRes.statusCode})');
            }
          }
          // Pendência de exclusão
          final pendingAvatarDelete = prefs.getBool('pending_avatar_delete_$userId');
          if (pendingAvatarDelete == true) {
            debugPrint('[SyncService] Excluindo foto de perfil pendente do usuário $userId...');
            final delRes = await DioClient.delete('/usuarios/$userId/foto');
            if (delRes.statusCode == 200 || delRes.statusCode == 204) {
              await prefs.remove('pending_avatar_delete_$userId');
              userData['foto_perfil'] = null;
              await prefs.setString('currentUser', jsonEncode(userData));
              AvatarCacheService.notifyAvatarChanged();
              debugPrint('[SyncService] Foto de perfil excluída com sucesso no ciclo de sincronização.');
            } else if ((delRes.statusCode ?? 0) >= 500) {
              transientUploadError ??= Exception('Falha temporária ao excluir foto de perfil (${delRes.statusCode})');
            }
          }
        }
      }
    } catch (e) {
      debugPrint('[SyncService] Erro ao sincronizar foto de perfil: $e');
      transientUploadError ??= e;
    }

    if (transientUploadError != null) {
      throw transientUploadError;
    }
  }

  // Baixa alterações recentes da nuvem com paginação por cursor (keyset) para o banco local Isar
  Future<void> pullSync({bool forceFullSync = false, int pageSize = 100}) async {
    final prefs = await SharedPreferences.getInstance();
    final isar = LocalDatabase.isar;

    // Se o banco local estiver vazio de viagens, ou forceFullSync for true:
    // Faz PULL COMPLETO sem updatedAfter para restaurar todo o histórico do motorista da nuvem
    final localCount = await isar.viagemCollections.count();
    final shouldFullSync = forceFullSync || localCount == 0;

    final String? lastSyncStr = shouldFullSync ? null : prefs.getString('last_pull_sync_date');
    if (shouldFullSync) {
      await prefs.remove('last_pull_sync_date');
      debugPrint('[SyncService] Banco local vazio ou full sync solicitado ($localCount registros). Puxando histórico completo paginado...');
    }

    DateTime parseDate(String d) {
      if (d.contains('/')) {
        final parts = d.split(' ')[0].split('/');
        return DateTime(int.parse(parts[2]), int.parse(parts[1]), int.parse(parts[0]));
      }
      final parsed = DateTime.parse(d);
      return parsed.isUtc ? parsed.toLocal() : parsed;
    }

    String? cursor;
    String? firstPageServerTime;
    List? viagensAtivasServidor;
    List? despesasAtivasServidor;
    bool hasMore = true;
    int pageCount = 0;
    const int maxPages = 200;
    final Set<String> seenCursors = <String>{};

    while (hasMore && pageCount < maxPages) {
      pageCount += 1;
      final queryParams = <String, dynamic>{
        'limit': pageSize.clamp(1, 500),
        if (lastSyncStr != null) 'updatedAfter': lastSyncStr,
        if (cursor != null) 'cursor': cursor,
      };

      final response = await DioClient.get('/sync/pull', queryParameters: queryParams);

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception('Falha no PullSync página $pageCount (Status ${response.statusCode}): ${response.body}');
      }

      final jsonBody = jsonDecode(response.body);
      final data = jsonBody['data'];
      if (data == null || data is! Map) break;

      if (pageCount == 1) {
        firstPageServerTime = data['server_time']?.toString();
        if (data['viagens_ativas_ids'] is List) {
          viagensAtivasServidor = data['viagens_ativas_ids'] as List;
        }
        if (data['despesas_ativas_ids'] is List) {
          despesasAtivasServidor = data['despesas_ativas_ids'] as List;
        }
      }

      final List viagensRaw = data['viagens'] is List ? data['viagens'] as List : const [];
      final List despesasRaw = data['despesas'] is List ? data['despesas'] as List : const [];
      final List jornadasRaw = data['jornadas'] is List ? data['jornadas'] as List : const [];

      await isar.writeTxn(() async {
        // Viagens
        for (final vRaw in viagensRaw) {
          if (vRaw is! Map) continue;
          final uuid = vRaw['_id']?.toString() ?? '';
          if (uuid.isEmpty) continue;
          var viagem = await isar.viagemCollections.filter().uuidEqualTo(uuid).findFirst();
          viagem ??= ViagemCollection()..uuid = uuid;

          if (viagem.id == Isar.autoIncrement || viagem.statusSincronizacao == 'sincronizado') {
            viagem.origemCidade = vRaw['origem']?['cidade'] ?? '';
            viagem.origemEstado = vRaw['origem']?['estado'] ?? '';
            viagem.origemLocalNome = vRaw['origem']?['local_nome']?.toString();
            viagem.pontoIntermediarioNome = vRaw['ponto_intermediario']?['nome']?.toString();
            viagem.destinoCidade = vRaw['destino']?['cidade'] ?? '';
            viagem.destinoEstado = vRaw['destino']?['estado'] ?? '';
            viagem.destinoLocalNome = vRaw['destino']?['local_nome']?.toString();

            final vSnap = vRaw['veiculo_snapshot'] is Map ? vRaw['veiculo_snapshot'] as Map : null;
            viagem.veiculoId = vRaw['veiculo_id'] is Map
                ? (vRaw['veiculo_id']['_id'] ?? vRaw['veiculo_id']['id'])?.toString()
                : vRaw['veiculo_id']?.toString();
            viagem.veiculoPlaca = vSnap?['placa']?.toString();
            viagem.veiculoModelo = vSnap?['modelo']?.toString();
            viagem.veiculoNumeroFrota = vSnap?['numero_frota']?.toString();

            viagem.regimeCarga = vRaw['regime_carga']?.toString();
            viagem.capacidadeUtilizada = vRaw['capacidade_utilizada'] != null
                ? (vRaw['capacidade_utilizada'] as num).toDouble()
                : null;
            viagem.unidadeCarga = vRaw['unidade_carga']?.toString();
            viagem.localKmAnterior = vRaw['local_km_anterior']?.toString();
            viagem.descricao = vRaw['descricao']?.toString();
            viagem.trechosJson = vRaw['trechos'] is List && (vRaw['trechos'] as List).isNotEmpty
                ? jsonEncode(vRaw['trechos'])
                : null;

            viagem.rotaMetaId = vRaw['rota_meta_id']?.toString();
            final metaSnap = vRaw['meta_snapshot'] is Map ? vRaw['meta_snapshot'] as Map : null;
            viagem.metaKmL = metaSnap?['meta_km_l'] != null ? (metaSnap!['meta_km_l'] as num).toDouble() : null;
            viagem.metaKmPadrao = metaSnap?['km_padrao'] != null ? (metaSnap!['km_padrao'] as num).toDouble() : null;
            viagem.metaVersaoTabela = metaSnap?['versao_tabela']?.toString();

            viagem.kmInicial = (vRaw['km_inicial'] as num).toDouble();
            viagem.kmFinal = vRaw['km_final'] != null ? (vRaw['km_final'] as num).toDouble() : null;
            viagem.valorAdiantamento = vRaw['valor_adiantamento'] != null ? (vRaw['valor_adiantamento'] as num).toDouble() : null;

            viagem.dataInicio = parseDate(vRaw['data_inicio'].toString());
            if (vRaw['data_fim'] != null) {
              viagem.dataFim = parseDate(vRaw['data_fim'].toString());
            }
            viagem.status = vRaw['status'] ?? 'em_andamento';
            viagem.statusSincronizacao = 'sincronizado';
            viagem.motivoErroValidacao = null;

            await isar.viagemCollections.put(viagem);
          }
        }

        // Despesas
        for (final dRaw in despesasRaw) {
          if (dRaw is! Map) continue;
          final uuid = dRaw['_id']?.toString() ?? '';
          if (uuid.isEmpty) continue;
          var despesa = await isar.despesaCollections.filter().uuidEqualTo(uuid).findFirst();
          despesa ??= DespesaCollection()..uuid = uuid;

          final fotoLocal = await resolverOuRecuperarFotoLocal(uuid, despesa.fotoAnexoLocalPath);
          if (fotoLocal != null) {
            despesa.fotoAnexoLocalPath = fotoLocal;
          }

          if (despesa.id == Isar.autoIncrement || despesa.statusSincronizacao == 'sincronizado') {
            despesa.viagemId = dRaw['viagem_id'].toString();
            despesa.tipo = dRaw['tipo'].toString();
            despesa.valorTotal = (dRaw['valor_total'] as num).toDouble();
            despesa.data = parseDate(dRaw['data'].toString());
            despesa.local = dRaw['local']?.toString();
            despesa.numeroNota = dRaw['numero_nota']?.toString();
            despesa.chaveNfe = dRaw['chave_nfe']?.toString();
            despesa.cnpjFornecedor = dRaw['cnpj_fornecedor']?.toString();
            despesa.origemLeitura = dRaw['origem_leitura']?.toString();
            final locMap = dRaw['localizacao'] is Map ? dRaw['localizacao'] as Map : null;
            despesa.latitude = locMap?['latitude'] is num ? (locMap!['latitude'] as num).toDouble() : null;
            despesa.longitude = locMap?['longitude'] is num ? (locMap!['longitude'] as num).toDouble() : null;
            despesa.precisaoGps = locMap?['precisao'] is num ? (locMap!['precisao'] as num).toDouble() : null;
            despesa.descricao = dRaw['descricao']?.toString();
            despesa.litros = dRaw['litros'] != null ? (dRaw['litros'] as num).toDouble() : null;
            despesa.valorLitro = dRaw['valor_litro'] != null ? (dRaw['valor_litro'] as num).toDouble() : null;
            despesa.tipoCombustivel = dRaw['tipo_combustivel']?.toString();
            despesa.kmAtual = dRaw['km_atual'] != null ? (dRaw['km_atual'] as num).toDouble() : null;
            despesa.tanqueCheio = dRaw['tanque_cheio'] is bool ? dRaw['tanque_cheio'] as bool : null;
            despesa.tipoRefeicao = dRaw['tipo_refeicao']?.toString();
            despesa.oficinaNome = dRaw['oficina_nome']?.toString();
            despesa.pracaNome = dRaw['praca_nome']?.toString();
            despesa.pagoPeloMotorista = dRaw['pago_pelo_motorista'] == true;
            despesa.statusAuditoria = dRaw['status_auditoria']?.toString();
            final auditoriaMap = dRaw['auditoria'] is Map ? dRaw['auditoria'] as Map : null;
            despesa.motivoReprovacao = auditoriaMap?['motivo_reprovacao']?.toString();

            final remoteUrl = dRaw['foto_anexo'];
            if (remoteUrl != null && remoteUrl.toString().isNotEmpty) {
              despesa.fotoAnexoUrl = remoteUrl.toString();
            }

            despesa.statusSincronizacao = 'sincronizado';
            despesa.motivoErroValidacao = null;

            await isar.despesaCollections.put(despesa);
          }
        }

        // Jornadas
        for (final jRaw in jornadasRaw) {
          if (jRaw is! Map) continue;
          final dataRef = jRaw['data_referencia']?.toString() ?? '';
          if (dataRef.isEmpty) continue;
          var jornada = await isar.jornadaDiariaCollections
              .filter()
              .dataReferenciaEqualTo(dataRef)
              .findFirst();
          if (jornada != null &&
              jornada.statusSincronizacao != 'sincronizado' &&
              jornada.statusSincronizacao != 'erro_validacao') {
            continue;
          }
          jornada ??= JornadaDiariaCollection()..uuid = (jRaw['_id'] ?? dataRef).toString();
          final ini = jRaw['inicio_jornada'] is Map ? jRaw['inicio_jornada'] as Map : const {};
          final ref = jRaw['refeicao'] is Map ? jRaw['refeicao'] as Map : const {};
          final per = jRaw['pernoite'] is Map ? jRaw['pernoite'] as Map : const {};
          jornada
            ..dataReferencia = dataRef
            ..cicloReferencia = (jRaw['ciclo_referencia'] ?? dataRef.substring(0, 7)).toString()
            ..tipoDia = (jRaw['tipo_dia'] ?? 'TRABALHO').toString()
            ..cidadeFolga = jRaw['cidade_folga']?.toString()
            ..veiculoId = jRaw['veiculo_id']?.toString()
            ..viagemId = jRaw['viagem_id']?.toString()
            ..inicioLocal = ini['local']?.toString()
            ..inicioHora = ini['hora']?.toString()
            ..inicioKm = ini['km'] is num ? (ini['km'] as num).toDouble() : null
            ..refeicaoInicio = ref['hora_inicio']?.toString()
            ..refeicaoTermino = ref['hora_termino']?.toString()
            ..pernoiteLocal = per['local']?.toString()
            ..pernoiteHora = per['hora_inicio']?.toString()
            ..pernoiteKm = per['km'] is num ? (per['km'] as num).toDouble() : null
            ..tempoEsperaJson = jRaw['tempo_espera'] is List && (jRaw['tempo_espera'] as List).isNotEmpty
                ? jsonEncode(jRaw['tempo_espera'])
                : null
            ..eventosJson = jRaw['eventos'] is List && (jRaw['eventos'] as List).isNotEmpty
                ? jsonEncode(jRaw['eventos'])
                : null
            ..ocorrenciasJson = jRaw['ocorrencias'] is List && (jRaw['ocorrencias'] as List).isNotEmpty
                ? jsonEncode(jRaw['ocorrencias'])
                : null
            ..observacoes = jRaw['observacoes']?.toString()
            ..fechamentoRdvId = jRaw['fechamento_rdv_id']?.toString()
            ..statusSincronizacao = 'sincronizado'
            ..motivoErroValidacao = null;
          await isar.jornadaDiariaCollections.put(jornada);
        }
      });

      // Metadados estáticos vêm apenas na 1ª página para economizar banda
      if (pageCount == 1) {
        if (data['veiculo'] != null) {
          await prefs.setString('currentVehicle', jsonEncode(data['veiculo']));
          debugPrint('[SyncService] Dados do veículo atualizados no cache: ${data['veiculo']['modelo']} (${data['veiculo']['placa']})');
        } else {
          await prefs.remove('currentVehicle');
        }

        if (data['veiculos_disponiveis'] is List) {
          await prefs.setString('availableVehicles', jsonEncode(data['veiculos_disponiveis']));
        }

        if (data['configuracoes_empresa'] is Map) {
          await prefs.setString('companyConfig', jsonEncode(data['configuracoes_empresa']));
        }

        if (data['rotas_metas'] is List) {
          final List rotasRaw = data['rotas_metas'] as List;
          await isar.writeTxn(() async {
            await isar.rotaMetaCollections.clear();
            for (final rRaw in rotasRaw) {
              if (rRaw is! Map) continue;
              final remoteId = (rRaw['_id'] ?? rRaw['id'])?.toString() ?? '';
              if (remoteId.isEmpty) continue;
              final rota = RotaMetaCollection()
                ..remoteId = remoteId
                ..origemCidade = (rRaw['origem_cidade'] ?? '').toString()
                ..origemEstado = rRaw['origem_estado']?.toString()
                ..origemLocal = rRaw['origem_local']?.toString()
                ..unidadeProdutora = rRaw['unidade_produtora']?.toString()
                ..destinoCidade = (rRaw['destino_cidade'] ?? '').toString()
                ..destinoEstado = rRaw['destino_estado']?.toString()
                ..destinoLocal = rRaw['destino_local']?.toString()
                ..regimeCarga = rRaw['regime_carga']?.toString()
                ..kmPadrao = rRaw['km_padrao'] is num ? (rRaw['km_padrao'] as num).toDouble() : null
                ..metasPorEixoJson = rRaw['metas_por_eixo'] is List ? jsonEncode(rRaw['metas_por_eixo']) : null
                ..versaoTabela = rRaw['versao_tabela']?.toString();
              await isar.rotaMetaCollections.put(rota);
            }
          });
        }

        if (data['fechamentos_rdv'] is List) {
          await prefs.setString('fechamentosRdv', jsonEncode(data['fechamentos_rdv']));
        }
      }

      // Avança paginação se o servidor indicar has_more
      final pagination = data['pagination'] is Map ? data['pagination'] as Map : null;
      final bool serverHasMore = pagination?['has_more'] == true;
      final String? nextCursor = pagination?['next_cursor']?.toString();

      if (serverHasMore && nextCursor != null && nextCursor.isNotEmpty && !seenCursors.contains(nextCursor)) {
        seenCursors.add(nextCursor);
        cursor = nextCursor;
        hasMore = true;
      } else {
        hasMore = false;
      }
    }

    // Reconciliação de exclusões do servidor executada apenas após o download completo de todas as páginas
    if (viagensAtivasServidor is List) {
      final setViagensAtivas = viagensAtivasServidor.map((id) => id.toString()).toSet();
      final viagensSincronizadas = await isar.viagemCollections
          .filter()
          .statusSincronizacaoEqualTo('sincronizado')
          .findAll();

      for (final v in viagensSincronizadas) {
        if (!setViagensAtivas.contains(v.uuid)) {
          debugPrint('[SyncService] Removendo do Isar viagem deletada no servidor: ${v.uuid}');
          await isar.writeTxn(() async {
            await isar.viagemCollections.delete(v.id);
          });
        }
      }
    }

    if (despesasAtivasServidor is List) {
      final setDespesasAtivas = despesasAtivasServidor.map((id) => id.toString()).toSet();
      final despesasSincronizadas = await isar.despesaCollections
          .filter()
          .statusSincronizacaoEqualTo('sincronizado')
          .findAll();

      for (final d in despesasSincronizadas) {
        if (!setDespesasAtivas.contains(d.uuid)) {
          debugPrint('[SyncService] Removendo do Isar despesa deletada no servidor: ${d.uuid}');
          if (d.fotoTiradaNoApp == true && d.fotoAnexoLocalPath != null && d.fotoAnexoLocalPath!.isNotEmpty) {
            try {
              final f = File(d.fotoAnexoLocalPath!);
              if (await f.exists()) await f.delete();
            } catch (_) {}
          }
          await isar.writeTxn(() async {
            await isar.despesaCollections.delete(d.id);
          });
        }
      }
    }

    // Salva o timestamp autoritativo do servidor (evita perda de registros por clock skew do celular)
    await prefs.setString(
      'last_pull_sync_date',
      firstPageServerTime ?? DateTime.now().toUtc().toIso8601String(),
    );
    debugPrint('[SyncService] PullSync paginado concluído com sucesso em $pageCount página(s).');
  }
}

