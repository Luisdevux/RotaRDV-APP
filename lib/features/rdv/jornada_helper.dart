// lib/features/rdv/jornada_helper.dart

/// Funções puras de cálculo de ciclo operacional RDV e validação de horários HH:mm.
abstract class JornadaHelper {
  static final RegExp _hhmmRegex = RegExp(r'^([01]\d|2[0-3]):([0-5]\d)$');

  /// Retorna true se vazio (quando opcional) ou se estiver estritamente no formato HH:mm (00:00..23:59).
  static bool isHoraValida(String value, {bool permitirVazio = true}) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return permitirVazio;
    return _hhmmRegex.hasMatch(trimmed);
  }

  /// Normaliza entradas simples como "8:5" ou "0830" em "08:05" / "08:30" quando possível.
  static String normalizarHora(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return '';
    if (_hhmmRegex.hasMatch(trimmed)) return trimmed;
    final colonParts = trimmed.split(':');
    if (colonParts.length == 2) {
      final h = int.tryParse(colonParts[0].trim());
      final m = int.tryParse(colonParts[1].trim());
      if (h != null && m != null && h >= 0 && h <= 23 && m >= 0 && m <= 59) {
        return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
      }
    }
    final digits = trimmed.replaceAll(RegExp(r'\D'), '');
    if (digits.length == 4) {
      final h = int.tryParse(digits.substring(0, 2));
      final m = int.tryParse(digits.substring(2, 4));
      if (h != null && m != null && h >= 0 && h <= 23 && m >= 0 && m <= 59) {
        return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
      }
    }
    return trimmed;
  }

  /// Calcula a diferença em minutos entre dois horários HH:mm (suporta virada de meia-noite).
  static int diffMinutos(String ini, String fim) {
    final m1 = _hhmmRegex.firstMatch(ini.trim());
    final m2 = _hhmmRegex.firstMatch(fim.trim());
    if (m1 == null || m2 == null) return 0;
    final a = int.parse(m1.group(1)!) * 60 + int.parse(m1.group(2)!);
    final b = int.parse(m2.group(1)!) * 60 + int.parse(m2.group(2)!);
    return b >= a ? b - a : (1440 - a + b);
  }

  /// Calcula o ciclo mensal YYYY-MM respeitando o dia_inicio_ciclo configurado na transportadora.
  /// Ex: diaInicioCiclo=21 -> 2026-03-21 pertence ao ciclo '2026-04'; 2026-04-20 pertence a '2026-04'.
  /// Ex: diaInicioCiclo=1 -> mês calendário padrão ('2026-03').
  static String calcularCiclo(DateTime dt, int diaInicioCiclo) {
    final diaCorte = diaInicioCiclo.clamp(1, 28);
    if (diaCorte <= 1) {
      return '${dt.year}-${dt.month.toString().padLeft(2, '0')}';
    }
    int ano = dt.year;
    int mes = dt.month;
    if (dt.day >= diaCorte) {
      mes += 1;
      if (mes > 12) {
        mes = 1;
        ano += 1;
      }
    }
    return '$ano-${mes.toString().padLeft(2, '0')}';
  }
}
