// test/services/sync_batch_helper_test.dart

import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:app_despesas/services/sync_batch_helper.dart';

void main() {
  group('SyncBatchHelper — Fatiamento em Lotes e HTTP 413 Adaptativo', () {
    test('deve fatiar lista grande em lotes estritamente abaixo do orçamento de bytes', () {
      final items = List.generate(
        40,
        (i) => <String, dynamic>{
          '_id': 'uuid-$i',
          'descricao': 'A' * 3000, // ~3 KiB cada item -> 40 itens = ~120 KiB
        },
      );

      const budget = 30 * 1024; // 30 KiB
      final chunks = SyncBatchHelper.chunkByByteBudget(
        items,
        entityKey: 'despesas',
        maxBytes: budget,
      );

      expect(chunks.length, greaterThanOrEqualTo(4));
      var totalCount = 0;
      for (final chunk in chunks) {
        totalCount += chunk.length;
        final bytes = SyncBatchHelper.estimateUtf8Bytes({'despesas': chunk});
        expect(bytes, lessThanOrEqualTo(budget));
      }
      expect(totalCount, 40);
    });

    test('deve dividir lote ao meio recursivamente quando servidor responder HTTP 413', () async {
      final items = List.generate(
        8,
        (i) => <String, dynamic>{
          '_id': 'item-$i',
          'payload': 'X' * 500,
        },
      );

      final committedBatches = <int>[];

      // Simula servidor que aceita no máximo 2 itens por lote (retorna 413 acima de 2)
      final summary = await SyncBatchHelper.sendAdaptiveChunks(
        entityKey: 'pontos_gps',
        items: items,
        maxBytes: 90 * 1024,
        sender: (payload) async {
          final list = payload['pontos_gps'] as List;
          if (list.length > 2) {
            return const SyncBatchHttpResult(
              statusCode: 413,
              serverMaxBytes: 2048,
              rawBody: '{"message":"Payload Too Large"}',
            );
          }
          return SyncBatchHttpResult(
            statusCode: 200,
            bodyMap: {
              'data': {'rejeitados': []},
            },
            rawBody: jsonEncode({'data': {'rejeitados': []}}),
          );
        },
        onBatchCommitted: (accepted, rejected) async {
          committedBatches.add(accepted.length);
        },
      );

      expect(summary.acceptedIds.length, 8);
      expect(summary.rejectedReasons, isEmpty);
      expect(summary.splitsOn413, 3); // 8 -> (4,4) -> (2,2,2,2)
      expect(committedBatches, [2, 2, 2, 2]);
    });

    test('deve marcar registro individualmente grande demais como rejeitado sem entrar em loop infinito', () async {
      final items = [
        <String, dynamic>{'_id': 'gigante-1', 'descricao': 'Z' * 150000},
      ];

      final summary = await SyncBatchHelper.sendAdaptiveChunks(
        entityKey: 'viagens',
        items: items,
        sender: (_) async => const SyncBatchHttpResult(statusCode: 413),
      );

      expect(summary.acceptedIds, isEmpty);
      expect(summary.rejectedReasons.containsKey('gigante-1'), isTrue);
      expect(summary.batchesSent, 1);
    });

    test('deve recalibrar orçamento dos próximos lotes ao receber header X-Sync-Max-Bytes menor do servidor', () async {
      final items = List.generate(
        10,
        (i) => <String, dynamic>{
          '_id': 'cal-$i',
          'texto': 'B' * 600,
        },
      );

      final tamanhosEnviados = <int>[];
      var chamadas = 0;

      final summary = await SyncBatchHelper.sendAdaptiveChunks(
        entityKey: 'despesas',
        items: items,
        maxBytes: 4000, // ~5 itens por lote inicial
        sender: (payload) async {
          chamadas += 1;
          final list = payload['despesas'] as List;
          tamanhosEnviados.add(list.length);
          // Na 1ª chamada, servidor anuncia teto menor (2200 bytes -> 90% = 1980 bytes)
          return SyncBatchHttpResult(
            statusCode: 200,
            serverMaxBytes: chamadas == 1 ? 2200 : null,
            bodyMap: {
              'data': {'rejeitados': []},
            },
            rawBody: '{"data":{"rejeitados":[]}}',
          );
        },
      );

      expect(summary.acceptedIds.length, 10);
      expect(tamanhosEnviados.first, greaterThan(tamanhosEnviados.last));
    });
  });
}
