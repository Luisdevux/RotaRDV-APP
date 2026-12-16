// lib/services/sync_batch_helper.dart

import 'dart:convert';

class SyncBatchHttpResult {
  final int statusCode;
  final Map<String, dynamic>? bodyMap;
  final int? serverMaxBytes;
  final String rawBody;

  const SyncBatchHttpResult({
    required this.statusCode,
    this.bodyMap,
    this.serverMaxBytes,
    this.rawBody = '',
  });
}

class SyncChunkExecutionSummary {
  final Set<String> acceptedIds;
  final Map<String, String> rejectedReasons; // id -> motivo
  final int batchesSent;
  final int splitsOn413;

  SyncChunkExecutionSummary({
    Set<String>? acceptedIds,
    Map<String, String>? rejectedReasons,
    this.batchesSent = 0,
    this.splitsOn413 = 0,
  })  : acceptedIds = acceptedIds ?? <String>{},
        rejectedReasons = rejectedReasons ?? <String, String>{};
}

/// Motor puro e testável de fatiamento em lotes com orçamento em bytes (<= 100 KiB)
/// e divisão adaptativa automática em respostas HTTP 413 (Payload Too Large).
class SyncBatchHelper {
  /// Margem de segurança abaixo dos 100 KiB (102.400 bytes) configurados no backend.
  static const int defaultMaxBatchBytes = 90 * 1024;

  static int estimateUtf8Bytes(Map<String, dynamic> payload) {
    return utf8.encode(jsonEncode(payload)).length;
  }

  /// Divide uma lista de registros serializados em lotes que respeitam [maxBytes].
  /// Se um único registro ultrapassar [maxBytes], isola-o em um lote unitário para
  /// permitir tratamento determinístico sem travar o restante da fila.
  static List<List<Map<String, dynamic>>> chunkByByteBudget(
    List<Map<String, dynamic>> items, {
    required String entityKey,
    int maxBytes = defaultMaxBatchBytes,
  }) {
    if (items.isEmpty) return const [];
    final safeMax = maxBytes < 1024 ? 1024 : maxBytes;
    final envelopeOverhead = utf8.encode('{"$entityKey":[]}').length;

    final chunks = <List<Map<String, dynamic>>>[];
    var current = <Map<String, dynamic>>[];
    var currentBytes = envelopeOverhead;

    for (final item in items) {
      final itemBytes = utf8.encode(jsonEncode(item)).length;
      final commaBytes = current.isEmpty ? 0 : 1;

      if (current.isNotEmpty && currentBytes + commaBytes + itemBytes > safeMax) {
        chunks.add(current);
        current = <Map<String, dynamic>>[];
        currentBytes = envelopeOverhead;
      }

      current.add(item);
      currentBytes += (current.length == 1 ? 0 : 1) + itemBytes;

      if (current.length == 1 && currentBytes > safeMax) {
        chunks.add(current);
        current = <Map<String, dynamic>>[];
        currentBytes = envelopeOverhead;
      }
    }

    if (current.isNotEmpty) {
      chunks.add(current);
    }
    return chunks;
  }

  /// Envia todos os [items] para o [entityKey] respeitando [maxBytes].
  /// Caso o servidor responda HTTP 413, reduz o tamanho do lote pela metade de forma
  /// recursiva (adaptando-se inclusive a tetos menores informados em X-Sync-Max-Bytes).
  static Future<SyncChunkExecutionSummary> sendAdaptiveChunks({
    required String entityKey,
    required List<Map<String, dynamic>> items,
    required Future<SyncBatchHttpResult> Function(Map<String, dynamic> payload) sender,
    Future<void> Function(Set<String> acceptedIds, Map<String, String> rejectedReasons)? onBatchCommitted,
    int maxBytes = defaultMaxBatchBytes,
  }) async {
    final acceptedIds = <String>{};
    final rejectedReasons = <String, String>{};
    var batchesSent = 0;
    var splitsOn413 = 0;

    Future<void> sendGroup(
      List<Map<String, dynamic>> group, {
      void Function(int serverMaxBytes)? onServerLimit,
    }) async {
      if (group.isEmpty) return;

      final payload = <String, dynamic>{entityKey: group};
      batchesSent += 1;
      final res = await sender(payload);

      if (res.serverMaxBytes != null && onServerLimit != null) {
        onServerLimit(res.serverMaxBytes!);
      }

      if (res.statusCode == 413) {
        if (group.length <= 1) {
          final onlyId = group.first['_id']?.toString() ?? '';
          if (onlyId.isNotEmpty) {
            final msg = 'Registro excede individualmente o limite de tamanho de lote do servidor (HTTP 413).';
            rejectedReasons[onlyId] = msg;
            if (onBatchCommitted != null) {
              await onBatchCommitted(<String>{}, {onlyId: msg});
            }
          }
          return;
        }

        splitsOn413 += 1;
        final mid = group.length ~/ 2;
        await sendGroup(group.sublist(0, mid), onServerLimit: onServerLimit);
        await sendGroup(group.sublist(mid), onServerLimit: onServerLimit);
        return;
      }

      if (res.statusCode != 200 && res.statusCode != 201) {
        throw Exception('Falha no PushSync [$entityKey] (Status ${res.statusCode}): ${res.rawBody}');
      }

      final dataField = res.bodyMap?['data'];
      final rejeitadosList = (dataField is Map && dataField['rejeitados'] is List)
          ? dataField['rejeitados'] as List
          : const [];

      final batchRejected = <String, String>{};
      for (final r in rejeitadosList) {
        if (r is Map) {
          final rId = r['id']?.toString() ?? '';
          if (rId.isNotEmpty) {
            batchRejected[rId] = r['motivo']?.toString() ?? 'Inconsistência de domínio';
          }
        }
      }

      final batchAccepted = <String>{};
      for (final item in group) {
        final id = item['_id']?.toString() ?? '';
        if (id.isEmpty) continue;
        if (batchRejected.containsKey(id)) {
          rejectedReasons[id] = batchRejected[id]!;
        } else {
          batchAccepted.add(id);
          acceptedIds.add(id);
        }
      }

      if (onBatchCommitted != null) {
        await onBatchCommitted(batchAccepted, batchRejected);
      }
    }

    var currentBudget = maxBytes;
    var remaining = List<Map<String, dynamic>>.from(items);
    while (remaining.isNotEmpty) {
      final batches = chunkByByteBudget(
        remaining,
        entityKey: entityKey,
        maxBytes: currentBudget,
      );
      final firstBatch = batches.first;
      remaining = remaining.sublist(firstBatch.length);
      await sendGroup(firstBatch, onServerLimit: (serverMax) {
        if (serverMax >= 1024 && serverMax < currentBudget) {
          // Aplica margem de segurança de 90% sobre o limite anunciado pelo servidor em X-Sync-Max-Bytes
          currentBudget = (serverMax * 0.9).floor().clamp(1024, currentBudget);
        }
      });
    }

    return SyncChunkExecutionSummary(
      acceptedIds: acceptedIds,
      rejectedReasons: rejectedReasons,
      batchesSent: batchesSent,
      splitsOn413: splitsOn413,
    );
  }
}
