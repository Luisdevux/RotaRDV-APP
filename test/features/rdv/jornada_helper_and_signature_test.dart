import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:app_despesas/features/rdv/jornada_helper.dart';
import 'package:app_despesas/features/rdv/signature_pad_widget.dart';

void main() {
  group('JornadaHelper - Ciclos RDV e Horários HH:mm', () {
    test('deve calcular ciclo operacional 21→20 com virada de mês e ano', () {
      expect(JornadaHelper.calcularCiclo(DateTime(2025, 11, 20), 21), '2025-11');
      expect(JornadaHelper.calcularCiclo(DateTime(2025, 11, 21), 21), '2025-12');
      expect(JornadaHelper.calcularCiclo(DateTime(2025, 12, 20), 21), '2025-12');
      expect(JornadaHelper.calcularCiclo(DateTime(2025, 12, 21), 21), '2026-01');
    });

    test('deve calcular ciclo civil padrão quando diaInicioCiclo = 1', () {
      expect(JornadaHelper.calcularCiclo(DateTime(2026, 4, 1), 1), '2026-04');
      expect(JornadaHelper.calcularCiclo(DateTime(2026, 4, 30), 1), '2026-04');
    });

    test('deve normalizar e validar horários HH:mm corretamente', () {
      expect(JornadaHelper.normalizarHora('8:5'), '08:05');
      expect(JornadaHelper.normalizarHora('0630'), '06:30');
      expect(JornadaHelper.normalizarHora('23:59'), '23:59');

      expect(JornadaHelper.isHoraValida('06:30'), isTrue);
      expect(JornadaHelper.isHoraValida(''), isTrue);
      expect(JornadaHelper.isHoraValida('', permitirVazio: false), isFalse);
      expect(JornadaHelper.isHoraValida('25:00'), isFalse);
      expect(JornadaHelper.isHoraValida('12:60'), isFalse);
      expect(JornadaHelper.isHoraValida('abc'), isFalse);
    });

    test('deve calcular diferença de minutos inclusive atravessando meia-noite', () {
      expect(JornadaHelper.diffMinutos('12:00', '13:00'), 60);
      expect(JornadaHelper.diffMinutos('06:00', '18:30'), 750);
      expect(JornadaHelper.diffMinutos('22:00', '01:30'), 210);
      expect(JornadaHelper.diffMinutos('invalido', '13:00'), 0);
    });
  });

  group('SignaturePadController - Traços, Escala e Exportação PNG', () {
    test('deve registrar traços, desfazer, limpar e exportar PNG válido com cabeçalho mágico 89 50 4E 47', () async {
      final ctrl = SignaturePadController();
      expect(ctrl.isEmpty, isTrue);
      expect(await ctrl.exportPngBytes(), isNull);

      ctrl.updateCanvasSize(const Size(320, 170));
      ctrl.startStroke(const Offset(10, 20));
      ctrl.appendPoint(const Offset(120, 80));
      ctrl.appendPoint(const Offset(240, 40));
      ctrl.endStroke();

      ctrl.startStroke(const Offset(40, 120));
      ctrl.endStroke();
      expect(ctrl.strokes.length, 2);

      ctrl.undo();
      expect(ctrl.strokes.length, 1);

      final pngBytes = await ctrl.exportPngBytes(width: 320, height: 120);
      expect(pngBytes, isNotNull);
      expect(pngBytes!.length, greaterThan(24));
      // Assinatura mágica PNG (89 50 4E 47)
      expect(pngBytes[0], 0x89);
      expect(pngBytes[1], 0x50);
      expect(pngBytes[2], 0x4E);
      expect(pngBytes[3], 0x47);

      ctrl.clear();
      expect(ctrl.isEmpty, isTrue);
      ctrl.dispose();
    });
  });
}
