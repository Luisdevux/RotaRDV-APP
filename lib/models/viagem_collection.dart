// lib/models/viagem_collection.dart

import 'package:isar/isar.dart';

part 'viagem_collection.g.dart';

@collection
class ViagemCollection {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String uuid;

  // Snapshot do veículo usado especificamente nesta viagem (permite troca de caminhão/frota)
  String? veiculoId;
  String? veiculoPlaca;
  String? veiculoModelo;
  String? veiculoNumeroFrota;

  late String origemCidade;
  late String origemEstado;
  String? origemLocalNome;

  // Ponto intermediário (UP / Usina / Companhia — MEDIA.pdf)
  String? pontoIntermediarioNome;

  late String destinoCidade;
  late String destinoEstado;
  String? destinoLocalNome;

  // Regime de carga e capacidade (C/C, V/C, V/V, CITY)
  String? regimeCarga;
  double? capacidadeUtilizada;
  String? unidadeCarga;
  String? localKmAnterior;
  String? descricao;

  // Lista serializada de trechos/fretes realizados dentro da viagem (verso Doc 38)
  String? trechosJson;

  // Snapshot de meta de consumo (Fase 2)
  String? rotaMetaId;
  double? metaKmL;
  double? metaKmPadrao;
  String? metaVersaoTabela;

  late double kmInicial;
  double? kmFinal;
  double? valorAdiantamento;

  late DateTime dataInicio;
  DateTime? dataFim;

  late String status; // 'em_andamento', 'concluída', 'cancelada'

  // Para controle Offline-First
  @Index()
  late String statusSincronizacao; // 'criado', 'editado', 'sincronizado', 'deletado', 'erro_validacao'
  String? motivoErroValidacao;
}
