// lib/features/despesas/cupom_fiscal_parser.dart

import 'dart:convert';

class CupomFiscalResultado {
  final String origemLeitura; // 'QR_CODE' ou 'OCR'
  final String? chaveNfe;
  final String? cnpjFornecedor;
  final String? uf;
  final String? numeroNota;
  final String? local;
  final double? valorTotal;
  final double? litros;
  final double? valorLitro;
  final String? tipoCombustivel;
  final String? categoriaSugerida;
  final DateTime? dataEmissao;

  const CupomFiscalResultado({
    required this.origemLeitura,
    this.chaveNfe,
    this.cnpjFornecedor,
    this.uf,
    this.numeroNota,
    this.local,
    this.valorTotal,
    this.litros,
    this.valorLitro,
    this.tipoCombustivel,
    this.categoriaSugerida,
    this.dataEmissao,
  });

  int get camposExtraidosCount {
    var count = 0;
    if (chaveNfe != null && chaveNfe!.isNotEmpty) count++;
    if (numeroNota != null && numeroNota!.isNotEmpty) count++;
    if (local != null && local!.isNotEmpty) count++;
    if (valorTotal != null && valorTotal! > 0) count++;
    if (litros != null && litros! > 0) count++;
    if (valorLitro != null && valorLitro! > 0) count++;
    if (tipoCombustivel != null && tipoCombustivel!.isNotEmpty) count++;
    if (dataEmissao != null) count++;
    return count;
  }

  bool get temDados => camposExtraidosCount > 0;
}

/// Parser determinístico 100% offline para QR Codes fiscais brasileiros (NFC-e v1/v2,
/// SAT CF-e SP, código de barras DANFE 44 dígitos) e texto bruto de OCR (ML Kit).
class CupomFiscalParser {
  static const Map<String, String> _ufByIbge = {
    '11': 'RO', '12': 'AC', '13': 'AM', '14': 'RR', '15': 'PA', '16': 'AP', '17': 'TO',
    '21': 'MA', '22': 'PI', '23': 'CE', '24': 'RN', '25': 'PB', '26': 'PE', '27': 'AL',
    '28': 'SE', '29': 'BA', '31': 'MG', '32': 'ES', '33': 'RJ', '35': 'SP', '41': 'PR',
    '42': 'SC', '43': 'RS', '50': 'MS', '51': 'MT', '52': 'GO', '53': 'DF',
  };

  static String sanitizarDigitos(String raw) => raw.replaceAll(RegExp(r'\D'), '');

  /// Valida chave de acesso NF-e (mod 55), NFC-e (mod 65) ou CF-e SAT (mod 59) pelo Módulo 11.
  static bool isValidChaveNfe(String raw) {
    final chave = sanitizarDigitos(raw);
    if (chave.length != 44) return false;

    final ufCode = chave.substring(0, 2);
    if (!_ufByIbge.containsKey(ufCode)) return false;

    final mes = int.tryParse(chave.substring(4, 6)) ?? 0;
    if (mes < 1 || mes > 12) return false;

    final modelo = chave.substring(20, 22);
    if (modelo != '55' && modelo != '59' && modelo != '65') return false;

    var soma = 0;
    var peso = 2;
    for (var i = 42; i >= 0; i--) {
      soma += int.parse(chave[i]) * peso;
      peso = peso == 9 ? 2 : peso + 1;
    }
    final resto = soma % 11;
    final dv = (resto == 0 || resto == 1) ? 0 : (11 - resto);
    return dv == int.parse(chave[43]);
  }

  static CupomFiscalResultado? parseChave44(
    String raw, {
    String origem = 'QR_CODE',
    double? valorTotal,
    DateTime? dataEmissao,
  }) {
    final chave = sanitizarDigitos(raw);
    if (!isValidChaveNfe(chave)) return null;

    final uf = _ufByIbge[chave.substring(0, 2)];
    final cnpj = chave.substring(6, 20);
    final numeroNotaInt = int.tryParse(chave.substring(25, 34));
    final numeroNota = numeroNotaInt != null ? numeroNotaInt.toString() : chave.substring(25, 34);

    return CupomFiscalResultado(
      origemLeitura: origem,
      chaveNfe: chave,
      cnpjFornecedor: cnpj,
      uf: uf,
      numeroNota: numeroNota,
      valorTotal: valorTotal,
      dataEmissao: dataEmissao,
    );
  }

  /// Faz parse offline de QR Code NFC-e (v1/v2), SAT CF-e (SP) ou Código de Barras DANFE (44 dígitos).
  static CupomFiscalResultado? parseQrCode(String rawContent) {
    final raw = rawContent.trim();
    if (raw.isEmpty) return null;

    // 1. Código de barras puro de 44 dígitos (DANFE / NF-e / NFC-e)
    final onlyDigits = sanitizarDigitos(raw);
    if (onlyDigits.length == 44 && isValidChaveNfe(onlyDigits)) {
      return parseChave44(onlyDigits, origem: 'QR_CODE');
    }

    // 2. Formato SAT CF-e (SP): CHAVE44|YYYYMMDDHHMMSS|VALOR_TOTAL|CPF_CNPJ_DEST|ASSINATURA
    if (raw.contains('|') && !raw.toLowerCase().startsWith('http')) {
      final parts = raw.split('|');
      if (parts.isNotEmpty) {
        final maybeChave = sanitizarDigitos(parts[0]);
        if (maybeChave.length == 44 && isValidChaveNfe(maybeChave)) {
          DateTime? dataSat;
          if (parts.length > 1) {
            dataSat = _parseSatTimestamp(parts[1]);
          }
          double? valorSat;
          if (parts.length > 2) {
            valorSat = _parseDecimalFlexible(parts[2]);
          }
          return parseChave44(
            maybeChave,
            origem: 'QR_CODE',
            valorTotal: valorSat,
            dataEmissao: dataSat,
          );
        }
      }
    }

    // 3. URL de NFC-e (SEFAZ v1 e v2)
    final uri = Uri.tryParse(raw);
    if (uri != null && uri.queryParameters.isNotEmpty) {
      // NFC-e v2: ?p=CHAVE44|2|1|1|HASH (ou contingência offline com vNF em partes extras)
      final pParam = uri.queryParameters['p'] ?? uri.queryParameters['P'];
      if (pParam != null && pParam.isNotEmpty) {
        final parts = pParam.split('|');
        final maybeChave = sanitizarDigitos(parts[0]);
        if (maybeChave.length == 44 && isValidChaveNfe(maybeChave)) {
          double? vNf;
          DateTime? dt;
          // Em contingência offline NFC-e v2: chave|2|tpAmb|dia|vNF|digVal|cIdToken|hash
          if (parts.length >= 6) {
            vNf = _parseDecimalFlexible(parts[4]);
          }
          return parseChave44(maybeChave, origem: 'QR_CODE', valorTotal: vNf, dataEmissao: dt);
        }
      }

      // NFC-e v1: ?chNFe=CHAVE44&nVersao=100&tpAmb=1&dhEmi=...&vNF=123.45
      final chNfe = uri.queryParameters['chNFe'] ??
          uri.queryParameters['chnfe'] ??
          uri.queryParameters['chave'];
      if (chNfe != null && isValidChaveNfe(chNfe)) {
        final vNf = _parseDecimalFlexible(uri.queryParameters['vNF'] ?? uri.queryParameters['vnf']);
        final dhEmi = _parseDhEmi(uri.queryParameters['dhEmi'] ?? uri.queryParameters['dhemi']);
        return parseChave44(chNfe, origem: 'QR_CODE', valorTotal: vNf, dataEmissao: dhEmi);
      }
    }

    // 4. Fallback: procura qualquer sequência de 44 dígitos válida embutida na URL/texto
    final match44 = RegExp(r'\d{44}').firstMatch(raw);
    if (match44 != null && isValidChaveNfe(match44.group(0)!)) {
      return parseChave44(match44.group(0)!, origem: 'QR_CODE');
    }

    return null;
  }

  /// Faz extração heurística estruturada a partir de texto OCR de cupons fiscais brasileiros.
  static CupomFiscalResultado parseOcrText(String rawText) {
    final text = rawText.trim();
    if (text.isEmpty) {
      return const CupomFiscalResultado(origemLeitura: 'OCR');
    }

    final lines = text
        .split(RegExp(r'\r?\n'))
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty)
        .toList();

    // 1. Tenta localizar chave de 44 dígitos (mesmo separada por espaços a cada 4 dígitos)
    String? chaveNfe;
    String? cnpj;
    String? uf;
    String? numeroNota;

    final chaveMatch = RegExp(r'(?:\d[\s.\-]?){44}').firstMatch(text);
    if (chaveMatch != null) {
      final candidate = sanitizarDigitos(chaveMatch.group(0)!);
      if (candidate.length == 44 && isValidChaveNfe(candidate)) {
        final parsed = parseChave44(candidate, origem: 'OCR');
        if (parsed != null) {
          chaveNfe = parsed.chaveNfe;
          cnpj = parsed.cnpjFornecedor;
          uf = parsed.uf;
          numeroNota = parsed.numeroNota;
        }
      }
    }

    // 2. CNPJ avulso se ainda não obtido pela chave
    if (cnpj == null) {
      final cnpjMatch = RegExp(r'CNPJ[:\s]*(\d{2}\.?\d{3}\.?\d{3}/?\d{4}-?\d{2})', caseSensitive: false)
          .firstMatch(text);
      if (cnpjMatch != null) {
        final digits = sanitizarDigitos(cnpjMatch.group(1)!);
        if (digits.length == 14) cnpj = digits;
      }
    }

    // 3. Número da nota / NFC-e / COO / Extrato
    if (numeroNota == null) {
      final notaPatterns = [
        RegExp(r'NFC-?e\s*(?:n[º°o.]*|numero)?\s*[:\s]*0*(\d{1,9})', caseSensitive: false),
        RegExp(r'NF-?e\s*(?:n[º°o.]*|numero)?\s*[:\s]*0*(\d{1,9})', caseSensitive: false),
        RegExp(r'EXTRATO\s*(?:N[º°o.]*)?\s*[:\s]*0*(\d{1,9})', caseSensitive: false),
        RegExp(r'\bCOO\b\s*[:\s]*0*(\d{1,9})', caseSensitive: false),
        RegExp(r'CUPOM\s*(?:FISCAL)?\s*(?:N[º°o.]*)?\s*[:\s]*0*(\d{1,9})', caseSensitive: false),
      ];
      for (final rx in notaPatterns) {
        final m = rx.firstMatch(text);
        if (m != null && m.group(1) != null) {
          numeroNota = m.group(1);
          break;
        }
      }
    }

    // 4. Estabelecimento / Local (primeiras linhas úteis antes do CNPJ/endereço)
    final local = _extrairNomeEstabelecimento(lines);

    // 5. Data/hora (DD/MM/YYYY opcionalmente seguida de HH:mm)
    final dataEmissao = _extrairDataHora(text);

    // 6. Tipo de combustível e categoria sugerida
    final upper = text.toUpperCase();
    final tipoCombustivel = _detectarCombustivel(upper);

    // 7. Valor total priorizado
    double? valorTotal = _extrairValorTotal(lines);

    // 8. Litros e Valor/Litro (para abastecimentos)
    final fuelMetrics = _extrairLitrosEValorLitro(lines, valorTotal);
    double? litros = fuelMetrics.$1;
    double? valorLitro = fuelMetrics.$2;

    if (valorTotal == null && litros != null && valorLitro != null) {
      valorTotal = double.parse((litros * valorLitro).toStringAsFixed(2));
    } else if (valorLitro == null && litros != null && litros > 0 && valorTotal != null && valorTotal > 0) {
      final derived = valorTotal / litros;
      if (derived >= 1.0 && derived <= 25.0) {
        valorLitro = double.parse(derived.toStringAsFixed(4));
      }
    }

    final categoriaSugerida = _sugerirCategoria(upper, tipoCombustivel, litros);

    return CupomFiscalResultado(
      origemLeitura: 'OCR',
      chaveNfe: chaveNfe,
      cnpjFornecedor: cnpj,
      uf: uf,
      numeroNota: numeroNota,
      local: local,
      valorTotal: valorTotal,
      litros: litros,
      valorLitro: valorLitro,
      tipoCombustivel: tipoCombustivel,
      categoriaSugerida: categoriaSugerida,
      dataEmissao: dataEmissao,
    );
  }

  static String? _extrairNomeEstabelecimento(List<String> lines) {
    final skipPatterns = RegExp(
      r'^(DANFE|DOCUMENTO\s+AUXILIAR|EXTRATO|CUPOM\s+FISCAL|NFC-?E|NF-?E|CNPJ|CPF|IE:|IM:|RUA\b|AV\b|AVENIDA|ROD\b|RODOVIA|BR[\s\-]\d|CEP|FONE|TEL)',
      caseSensitive: false,
    );

    for (var i = 0; i < lines.length && i < 6; i++) {
      final line = lines[i].replaceAll(RegExp(r'\s+'), ' ').trim();
      if (line.length < 4 || line.length > 80) continue;
      if (skipPatterns.hasMatch(line)) continue;
      // Precisa ter letras suficientes (evita linhas só de números/símbolos)
      final letterCount = RegExp(r'[A-Za-zÀ-ÿ]').allMatches(line).length;
      if (letterCount < 4) continue;
      return line;
    }
    return null;
  }

  static DateTime? _extrairDataHora(String text) {
    final m = RegExp(r'(\d{2})/(\d{2})/(\d{4})(?:\s+(\d{2}):(\d{2})(?::(\d{2}))?)?').firstMatch(text);
    if (m == null) return null;
    final day = int.tryParse(m.group(1)!);
    final month = int.tryParse(m.group(2)!);
    final year = int.tryParse(m.group(3)!);
    final hour = int.tryParse(m.group(4) ?? '12') ?? 12;
    final minute = int.tryParse(m.group(5) ?? '0') ?? 0;
    if (day == null || month == null || year == null) return null;
    if (year < 2015 || year > DateTime.now().year + 1 || month < 1 || month > 12 || day < 1 || day > 31) {
      return null;
    }
    final dt = DateTime(year, month, day, hour.clamp(0, 23), minute.clamp(0, 59));
    if (dt.isAfter(DateTime.now().add(const Duration(days: 1)))) return null;
    return dt;
  }

  static String? _detectarCombustivel(String upper) {
    if (RegExp(r'ARLA[\s\-]*32').hasMatch(upper)) return 'ARLA_32';
    if (RegExp(r'DIESEL.*S[\s\-]?10|S[\s\-]?10.*DIESEL|OLEO\s+DIESEL\s+S[\s\-]?10|B\s*S[\s\-]?10').hasMatch(upper)) {
      return 'DIESEL_S10';
    }
    if (RegExp(r'DIESEL.*S[\s\-]?500|S[\s\-]?500|DIESEL\s+COMUM').hasMatch(upper)) {
      return 'DIESEL_S500';
    }
    if (RegExp(r'\bDIESEL\b').hasMatch(upper)) return 'DIESEL_S10';
    if (RegExp(r'GASOLINA').hasMatch(upper)) return 'GASOLINA';
    if (RegExp(r'ETANOL|ALCOOL\s+HIDRATADO').hasMatch(upper)) return 'ETANOL';
    return null;
  }

  static String? _sugerirCategoria(String upper, String? combustivel, double? litros) {
    if (combustivel != null || (litros != null && litros > 0) || RegExp(r'\bAUTO\s*POSTO\b|\bABASTECIMENTO\b|\bBICO\b|\bBOMBA\b').hasMatch(upper)) {
      return 'ABASTECIMENTO';
    }
    if (RegExp(r'PEDAGIO|PEDÁGIO|PRACA\s+DE\s+PED|CONCESSIONARIA|ECOVIAS|ROTA\s+DO\s+OESTE|CCR\b|ARTERIS').hasMatch(upper)) {
      return 'PEDAGIO';
    }
    if (RegExp(r'RESTAURANTE|CHURRASCARIA|LANCHONETE|REFEICAO|REFEIÇÃO|ALMOCO|ALMOÇO|MARMITEX|BUFFET').hasMatch(upper)) {
      return 'ALIMENTACAO';
    }
    if (RegExp(r'BORRACHARIA|OFICINA|AUTO\s*PECAS|AUTO\s*PEÇAS|MECANICA|MECÂNICA|MANUTENCAO|LUBRIFICANTE|FILTRO').hasMatch(upper)) {
      return 'MANUTENCAO';
    }
    return null;
  }

  static double? _extrairValorTotal(List<String> lines) {
    final priorityPatterns = [
      RegExp(r'VALOR\s+A\s+PAGAR|TOTAL\s+A\s+PAGAR', caseSensitive: false),
      RegExp(r'VALOR\s+TOTAL|V\.\s*TOTAL|TOTAL\s+GERAL|TOTAL\s+R\$', caseSensitive: false),
      RegExp(r'^TOTAL\b', caseSensitive: false),
    ];
    final ignorePattern = RegExp(r'TROCO|DESCONTO|TRIBUTO|IMPOSTO|ITEM|ITENS|QTD', caseSensitive: false);
    final moneyRx = RegExp(r'(?:R\$\s*)?(\d{1,3}(?:\.\d{3})*,\d{2}|\d+[.,]\d{2})');

    for (final prio in priorityPatterns) {
      for (var i = 0; i < lines.length; i++) {
        final line = lines[i];
        if (!prio.hasMatch(line) || ignorePattern.hasMatch(line)) continue;

        final matches = moneyRx.allMatches(line).toList();
        if (matches.isNotEmpty) {
          final val = _parseDecimalFlexible(matches.last.group(1));
          if (val != null && val > 0) return val;
        }
        // Alguns cupons colocam o valor na linha imediatamente abaixo do rótulo "VALOR A PAGAR R$"
        if (i + 1 < lines.length) {
          final nextMatches = moneyRx.allMatches(lines[i + 1]).toList();
          if (nextMatches.isNotEmpty) {
            final val = _parseDecimalFlexible(nextMatches.last.group(1));
            if (val != null && val > 0) return val;
          }
        }
      }
    }
    return null;
  }

  static (double?, double?) _extrairLitrosEValorLitro(List<String> lines, double? valorTotal) {
    double? litros;
    double? valorLitro;

    // Padrão clássico NFC-e posto: "150,500 L x 6,19" ou "150,500 LT X 6,190" ou "150,500 UN L 6,19"
    final linhaComboRx = RegExp(
      r'(\d+(?:[.,]\d{1,4})?)\s*(?:L|LT|LTS|LITROS?)\s*[xX\*]\s*(?:R\$\s*)?(\d+[.,]\d{2,4})',
      caseSensitive: false,
    );
    final linhaQtdeRx = RegExp(
      r'(?:QTD(?:E)?|LITROS?|VOL(?:UME)?)\s*[:=]?\s*(\d+(?:[.,]\d{1,4})?)\s*(?:L|LT|LTS)?',
      caseSensitive: false,
    );
    final linhaUnitRx = RegExp(
      r'(?:VL\.?\s*UNIT|V\.?\s*UNIT|UNIT(?:ARIO)?|R\$/L|PRECO\s*/\s*L)\s*[:=]?\s*(?:R\$\s*)?(\d+[.,]\d{2,4})',
      caseSensitive: false,
    );

    for (final line in lines) {
      final combo = linhaComboRx.firstMatch(line);
      if (combo != null) {
        final l = _parseDecimalFlexible(combo.group(1));
        final vl = _parseDecimalFlexible(combo.group(2));
        if (l != null && l > 0 && l <= 2000) litros = l;
        if (vl != null && vl >= 1.0 && vl <= 25.0) valorLitro = vl;
        if (litros != null && valorLitro != null) break;
      }

      if (litros == null) {
        final mL = linhaQtdeRx.firstMatch(line);
        if (mL != null) {
          final l = _parseDecimalFlexible(mL.group(1));
          if (l != null && l > 0 && l <= 2000) litros = l;
        }
      }

      if (valorLitro == null) {
        final mVl = linhaUnitRx.firstMatch(line);
        if (mVl != null) {
          final vl = _parseDecimalFlexible(mVl.group(1));
          if (vl != null && vl >= 1.0 && vl <= 25.0) valorLitro = vl;
        }
      }
    }

    // Validação cruzada: se litros * valorLitro difere absurdamente do valorTotal (> 5%), evita falso positivo
    if (litros != null && valorLitro != null && valorTotal != null && valorTotal > 0) {
      final expected = litros * valorLitro;
      final diffPct = (expected - valorTotal).abs() / valorTotal;
      if (diffPct > 0.05) {
        // Mantém valorLitro se realista e recalcula litros se fizer sentido
        final recalcLitros = valorTotal / valorLitro;
        if (recalcLitros > 0 && recalcLitros <= 2000) {
          litros = double.parse(recalcLitros.toStringAsFixed(3));
        }
      }
    }

    return (litros, valorLitro);
  }

  static DateTime? _parseSatTimestamp(String raw) {
    final digits = sanitizarDigitos(raw);
    if (digits.length < 8) return null;
    final y = int.tryParse(digits.substring(0, 4));
    final m = int.tryParse(digits.substring(4, 6));
    final d = int.tryParse(digits.substring(6, 8));
    final hh = digits.length >= 10 ? (int.tryParse(digits.substring(8, 10)) ?? 12) : 12;
    final mm = digits.length >= 12 ? (int.tryParse(digits.substring(10, 12)) ?? 0) : 0;
    final ss = digits.length >= 14 ? (int.tryParse(digits.substring(12, 14)) ?? 0) : 0;
    if (y == null || m == null || d == null) return null;
    if (m < 1 || m > 12 || d < 1 || d > 31) return null;
    return DateTime(y, m, d, hh.clamp(0, 23), mm.clamp(0, 59), ss.clamp(0, 59));
  }

  static DateTime? _parseDhEmi(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    final trimmed = raw.trim();
    // Tenta ISO direto
    final direct = DateTime.tryParse(trimmed);
    if (direct != null) return direct.toLocal();

    // NFC-e v1 usa dhEmi codificado em hexadecimal ASCII (ex: 323032362d31322d3135...)
    if (RegExp(r'^[0-9a-fA-F]+$').hasMatch(trimmed) && trimmed.length.isEven && trimmed.length >= 20) {
      try {
        final bytes = <int>[];
        for (var i = 0; i < trimmed.length; i += 2) {
          bytes.add(int.parse(trimmed.substring(i, i + 2), radix: 16));
        }
        final decoded = utf8.decode(bytes);
        final parsed = DateTime.tryParse(decoded);
        if (parsed != null) return parsed.toLocal();
      } catch (_) {}
    }
    return null;
  }

  static double? _parseDecimalFlexible(String? raw) {
    if (raw == null) return null;
    var s = raw.trim().replaceAll(RegExp(r'[^0-9.,]'), '');
    if (s.isEmpty) return null;
    if (s.contains(',') && s.contains('.')) {
      if (s.lastIndexOf(',') > s.lastIndexOf('.')) {
        s = s.replaceAll('.', '').replaceAll(',', '.');
      } else {
        s = s.replaceAll(',', '');
      }
    } else if (s.contains(',')) {
      s = s.replaceAll(',', '.');
    }
    return double.tryParse(s);
  }
}
