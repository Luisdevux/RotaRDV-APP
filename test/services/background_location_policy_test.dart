// test/services/background_location_policy_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:app_despesas/services/background_location_service.dart';

void main() {
  group('BackgroundLocationService — Política Multi-Tenant e Filtro GPS', () {
    test('deve parsear política de rastreamento da empresa aplicando limites seguros', () {
      final policy = RastreamentoPolicy.fromConfigMap({
        'rastreamento': {
          'ativo': true,
          'intervalo_segundos': 45,
          'distancia_minima_metros': 300,
          'precisao_maxima_metros': 80,
        },
      });
      expect(policy.ativo, isTrue);
      expect(policy.intervaloSegundos, 45);
      expect(policy.distanciaMinimaMetros, 300);
      expect(policy.precisaoMaximaMetros, 80.0);

      final desativado = RastreamentoPolicy.fromConfigMap({
        'rastreamento': {'ativo': false, 'intervalo_segundos': 1},
      });
      expect(desativado.ativo, isFalse);
      expect(desativado.intervaloSegundos, 15); // clamped ao mínimo seguro
    });

    test('deve filtrar leituras GPS ruidosas, permitir captura por distância ou tempo e calcular Haversine', () {
      const policy = RastreamentoPolicy(
        ativo: true,
        intervaloSegundos: 60,
        distanciaMinimaMetros: 250,
        precisaoMaximaMetros: 100,
      );
      final t0 = DateTime.utc(2026, 12, 10, 10, 0, 0);

      // 1. Leitura ruidosa (precisão > 100m) deve ser descartada
      expect(
        BackgroundLocationService.devePersistirLeitura(
          latitude: -8.76,
          longitude: -63.90,
          accuracyMeters: 250,
          timestamp: t0,
          policy: policy,
        ),
        isFalse,
      );

      // 2. Primeira leitura válida é sempre persistida
      expect(
        BackgroundLocationService.devePersistirLeitura(
          latitude: -8.76,
          longitude: -63.90,
          accuracyMeters: 12,
          timestamp: t0,
          policy: policy,
        ),
        isTrue,
      );

      // 3. Mesmo ponto após 10 segundos (< 60s e < 250m) -> descartado
      expect(
        BackgroundLocationService.devePersistirLeitura(
          latitude: -8.7601,
          longitude: -63.9001,
          accuracyMeters: 10,
          timestamp: t0.add(const Duration(seconds: 10)),
          policy: policy,
          lastLat: -8.76,
          lastLng: -63.90,
          lastSavedAt: t0,
        ),
        isFalse,
      );

      // 4. Mesmo ponto após 65 segundos (>= 60s) -> persistido (permite detecção de parada!)
      expect(
        BackgroundLocationService.devePersistirLeitura(
          latitude: -8.7601,
          longitude: -63.9001,
          accuracyMeters: 10,
          timestamp: t0.add(const Duration(seconds: 65)),
          policy: policy,
          lastLat: -8.76,
          lastLng: -63.90,
          lastSavedAt: t0,
        ),
        isTrue,
      );

      // 5. Deslocamento > 250m mesmo em 20 segundos -> persistido
      final distM = BackgroundLocationService.calcularDistanciaMetros(-8.76, -63.90, -8.765, -63.90);
      expect(distM, greaterThan(500));
      expect(
        BackgroundLocationService.devePersistirLeitura(
          latitude: -8.765,
          longitude: -63.90,
          accuracyMeters: 10,
          timestamp: t0.add(const Duration(seconds: 20)),
          policy: policy,
          lastLat: -8.76,
          lastLng: -63.90,
          lastSavedAt: t0,
        ),
        isTrue,
      );
    });
  });
}
