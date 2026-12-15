// lib/models/jornada_diaria_collection.dart

import 'package:isar/isar.dart';

part 'jornada_diaria_collection.g.dart';

@collection
class JornadaDiariaCollection {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String uuid;

  @Index(unique: true, replace: true)
  late String dataReferencia; // YYYY-MM-DD

  @Index()
  late String cicloReferencia; // YYYY-MM

  late String tipoDia; // TRABALHO, FOLGA, ATESTADO, FERIAS, MANUTENCAO_BASE
  String? cidadeFolga;

  String? veiculoId;
  String? viagemId;

  // Frente Doc 62: Horários de Trabalho e Descanso
  String? inicioLocal;
  String? inicioHora; // HH:mm
  double? inicioKm;

  String? refeicaoInicio; // HH:mm
  String? refeicaoTermino; // HH:mm

  String? pernoiteLocal;
  String? pernoiteHora; // HH:mm
  double? pernoiteKm;

  // Sublistas serializadas em JSON
  String? tempoEsperaJson;
  String? eventosJson;
  String? ocorrenciasJson;
  String? observacoes;

  // Bloqueio anti-rasura pós-assinatura
  String? fechamentoRdvId;

  @Index()
  late String statusSincronizacao; // criado, editado, sincronizado, deletado, erro_validacao
  String? motivoErroValidacao;
}
