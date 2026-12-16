// lib/models/rota_meta_collection.dart

import 'dart:convert';
import 'package:isar/isar.dart';

part 'rota_meta_collection.g.dart';

@collection
class RotaMetaCollection {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String remoteId;

  late String origemCidade;
  String? origemEstado;
  String? origemLocal;
  String? unidadeProdutora;

  late String destinoCidade;
  String? destinoEstado;
  String? destinoLocal;

  String? regimeCarga;
  double? kmPadrao;
  String? metasPorEixoJson;
  String? versaoTabela;

  double? obterMetaParaEixo(String? codigoEixo) {
    if (metasPorEixoJson == null || metasPorEixoJson!.isEmpty) return null;
    try {
      final decoded = jsonDecode(metasPorEixoJson!);
      if (decoded is! List || decoded.isEmpty) return null;
      final target = codigoEixo?.trim().toUpperCase() ?? '';
      if (target.isNotEmpty) {
        for (final item in decoded) {
          if (item is Map && item['codigo_eixo']?.toString().toUpperCase() == target) {
            final v = item['meta_km_l'];
            if (v is num) return v.toDouble();
          }
        }
      }
      if (decoded.length == 1 && decoded.first is Map && decoded.first['meta_km_l'] is num) {
        return (decoded.first['meta_km_l'] as num).toDouble();
      }
    } catch (_) {}
    return null;
  }

  String get tituloResumo {
    final orig = '$origemCidade${(origemEstado ?? '').isNotEmpty ? '/$origemEstado' : ''}';
    final dest = '$destinoCidade${(destinoEstado ?? '').isNotEmpty ? '/$destinoEstado' : ''}';
    final up = (unidadeProdutora ?? '').isNotEmpty ? ' • UP $unidadeProdutora' : '';
    final reg = (regimeCarga ?? '').isNotEmpty ? ' [$regimeCarga]' : '';
    return '$orig ➔ $dest$up$reg';
  }
}
