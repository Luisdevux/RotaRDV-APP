// lib/models/ponto_gps_collection.dart

import 'package:isar/isar.dart';

part 'ponto_gps_collection.g.dart';

@collection
class PontoGpsCollection {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String uuid;

  @Index()
  late String viagemId;

  late double latitude;
  late double longitude;
  double? precisao;
  double? velocidadeKmh;
  double? altitude;
  double? heading;

  @Index()
  late DateTime capturadoEm;

  @Index()
  late String statusSincronizacao; // 'criado', 'sincronizado', 'erro_validacao'
}
