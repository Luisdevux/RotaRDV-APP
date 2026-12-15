// test/features/despesas/cupom_fiscal_parser_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:app_despesas/features/despesas/cupom_fiscal_parser.dart';

String _gerarChaveValida({
  String cUF = '11',
  String aamm = '2612',
  String cnpj = '11222333000181',
  String mod = '65',
  String serie = '001',
  String nNF = '000382633',
}) {
  final base43 = '$cUF$aamm$cnpj$mod$serie${nNF}112345678';
  var soma = 0;
  var peso = 2;
  for (var i = 42; i >= 0; i--) {
    soma += int.parse(base43[i]) * peso;
    peso = peso == 9 ? 2 : peso + 1;
  }
  final resto = soma % 11;
  final dv = (resto == 0 || resto == 1) ? 0 : (11 - resto);
  return '$base43$dv';
}

void main() {
  group('CupomFiscalParser — QR Code Offline (NFC-e, SAT, DANFE) e OCR', () {
    test('deve validar chave 44 dígitos (Módulo 11) e decodificar QR Code NFC-e v2 offline', () {
      final chave = _gerarChaveValida(cUF: '11', mod: '65', nNF: '000382633');
      final urlNfceV2 = 'https://www.sefaz.ro.gov.br/nfce/consulta?p=$chave|2|1|1|ABCDEF123456';

      expect(CupomFiscalParser.isValidChaveNfe(chave), isTrue);

      final parsed = CupomFiscalParser.parseQrCode(urlNfceV2);
      expect(parsed, isNotNull);
      expect(parsed!.origemLeitura, 'QR_CODE');
      expect(parsed.chaveNfe, chave);
      expect(parsed.uf, 'RO');
      expect(parsed.cnpjFornecedor, '11222333000181');
      expect(parsed.numeroNota, '382633');
    });

    test('deve decodificar QR Code SAT CF-e SP extraindo chave, data exata e valor total', () {
      final chaveSat = _gerarChaveValida(cUF: '35', mod: '59', nNF: '000045120');
      final qrSat = '$chaveSat|20261214153022|489.75||ASSINATURA_BASE64';

      final parsed = CupomFiscalParser.parseQrCode(qrSat);
      expect(parsed, isNotNull);
      expect(parsed!.chaveNfe, chaveSat);
      expect(parsed.uf, 'SP');
      expect(parsed.numeroNota, '45120');
      expect(parsed.valorTotal, 489.75);
      expect(parsed.dataEmissao, DateTime(2026, 12, 14, 15, 30, 22));
    });

    test('deve rejeitar QR Code que não contém chave fiscal válida', () {
      expect(CupomFiscalParser.parseQrCode('https://example.com/menu-do-restaurante'), isNull);
      final chave = _gerarChaveValida();
      final dvInvalido = '${chave.substring(0, 43)}${(int.parse(chave[43]) + 1) % 10}';
      expect(CupomFiscalParser.parseQrCode(dvInvalido), isNull);
    });

    test('deve extrair posto, nota, litros, valor/litro, Diesel S10, total, data e chave de texto OCR de abastecimento', () {
      final chave = _gerarChaveValida(cUF: '51', mod: '65', nNF: '000829119');
      final chaveEspacada = chave.replaceAllMapped(RegExp(r'.{4}'), (m) => '${m.group(0)} ').trim();
      final textoOcr = '''
DANFE NFC-e
AUTO POSTO CASCATA LTDA
CNPJ: 11.222.333/0001-81
ROD BR 364 KM 12 - VILHENA RO
001 OLEO DIESEL S10
150,000 LT x 6,3900
VALOR A PAGAR R\$ 958,50
NFC-e nº 829119 Serie 001 10/12/2026 14:25:00
Chave de acesso:
$chaveEspacada
''';

      final parsed = CupomFiscalParser.parseOcrText(textoOcr);
      expect(parsed.origemLeitura, 'OCR');
      expect(parsed.local, 'AUTO POSTO CASCATA LTDA');
      expect(parsed.chaveNfe, chave);
      expect(parsed.numeroNota, '829119');
      expect(parsed.valorTotal, 958.50);
      expect(parsed.litros, 150.0);
      expect(parsed.valorLitro, 6.39);
      expect(parsed.tipoCombustivel, 'DIESEL_S10');
      expect(parsed.categoriaSugerida, 'ABASTECIMENTO');
      expect(parsed.dataEmissao, DateTime(2026, 12, 10, 14, 25));
    });

    test('deve identificar categoria ALIMENTACAO e valor total em cupom de restaurante via OCR', () {
      const textoOcr = '''
RESTAURANTE SABOR DA ESTRADA
CNPJ 22.333.444/0001-55
REFEICAO ALMOCO EXECUTIVO
DESCONTO R\$ 2,00
TOTAL A PAGAR R\$ 42,50
COO: 001234
12/12/2026 12:15
''';

      final parsed = CupomFiscalParser.parseOcrText(textoOcr);
      expect(parsed.local, 'RESTAURANTE SABOR DA ESTRADA');
      expect(parsed.valorTotal, 42.50);
      expect(parsed.numeroNota, '1234');
      expect(parsed.categoriaSugerida, 'ALIMENTACAO');
    });
  });
}
