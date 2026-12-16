import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:app_despesas/core/theme/app_theme.dart';
import 'package:app_despesas/features/viagem/widgets/viagem_acerto_card.dart';
import 'package:app_despesas/models/despesa_collection.dart';
import 'package:app_despesas/models/rota_meta_collection.dart';
import 'package:app_despesas/models/viagem_collection.dart';
import 'package:app_despesas/services/sync_service.dart';

void main() {
  group('RotaMetaCollection - Resolução Offline por Configuração de Eixos', () {
    test('deve retornar a meta correspondente ao eixo do veículo e formatar tituloResumo', () {
      final rota = RotaMetaCollection()
        ..remoteId = 'rota-1'
        ..origemCidade = 'Porto Velho'
        ..origemEstado = 'RO'
        ..unidadeProdutora = 'Usina Sorriso'
        ..destinoCidade = 'Vilhena'
        ..destinoEstado = 'RO'
        ..regimeCarga = 'C/C'
        ..metasPorEixoJson = jsonEncode([
          {'codigo_eixo': '7_EIXOS', 'meta_km_l': 2.05},
          {'codigo_eixo': '9_EIXOS', 'meta_km_l': 1.85},
        ]);

      expect(rota.obterMetaParaEixo('9_EIXOS'), 1.85);
      expect(rota.obterMetaParaEixo('7_eixos'), 2.05);
      expect(rota.obterMetaParaEixo('6_EIXOS'), isNull);
      expect(rota.tituloResumo, contains('Porto Velho/RO'));
      expect(rota.tituloResumo, contains('UP Usina Sorriso'));
      expect(rota.tituloResumo, contains('[C/C]'));
    });
  });

  group('PendingSyncSummary - Proteção de Jornadas no Logout', () {
    test('deve contabilizar jornadasPendentes em totalPendencias e hasPending', () {
      const resumoSemPend = PendingSyncSummary(
        viagensPendentes: 0,
        despesasPendentes: 0,
        fotosPendentes: 0,
        jornadasPendentes: 0,
      );
      expect(resumoSemPend.hasPending, isFalse);

      const resumoComJornada = PendingSyncSummary(
        viagensPendentes: 0,
        despesasPendentes: 0,
        fotosPendentes: 0,
        jornadasPendentes: 2,
      );
      expect(resumoComJornada.totalPendencias, 2);
      expect(resumoComJornada.hasPending, isTrue);
    });
  });

  group('ViagemAcertoCard - Cálculo de Reembolso e Devolução de Troco', () {
    testWidgets('deve exibir reembolso ignorando despesas pagas pela empresa e reprovadas', (tester) async {
      final viagem = ViagemCollection()
        ..uuid = 'v-acerto-1'
        ..valorAdiantamento = 100.0
        ..kmInicial = 10000;

      final despesas = [
        DespesaCollection()
          ..uuid = 'd1'
          ..viagemId = 'v-acerto-1'
          ..tipo = 'ABASTECIMENTO'
          ..valorTotal = 2000.0
          ..data = DateTime(2026, 4, 1)
          ..pagoPeloMotorista = false
          ..statusSincronizacao = 'sincronizado',
        DespesaCollection()
          ..uuid = 'd2'
          ..viagemId = 'v-acerto-1'
          ..tipo = 'PEDAGIO'
          ..valorTotal = 250.0
          ..data = DateTime(2026, 4, 1)
          ..pagoPeloMotorista = true
          ..statusAuditoria = 'aprovada'
          ..statusSincronizacao = 'sincronizado',
        DespesaCollection()
          ..uuid = 'd3'
          ..viagemId = 'v-acerto-1'
          ..tipo = 'ALIMENTACAO'
          ..valorTotal = 80.0
          ..data = DateTime(2026, 4, 1)
          ..pagoPeloMotorista = true
          ..statusAuditoria = 'reprovada'
          ..statusSincronizacao = 'sincronizado',
      ];

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: Scaffold(
            body: ViagemAcertoCard(viagem: viagem, despesas: despesas),
          ),
        ),
      );

      expect(find.textContaining('A receber (reembolso)'), findsOneWidget);
      expect(find.textContaining('150,00'), findsOneWidget);
      expect(find.textContaining('Pago pela empresa'), findsOneWidget);
    });
  });
}
