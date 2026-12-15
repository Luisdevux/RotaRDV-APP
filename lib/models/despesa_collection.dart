// lib/models/despesa_collection.dart

import 'package:isar/isar.dart';

part 'despesa_collection.g.dart';

@collection
class DespesaCollection {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String uuid;

  @Index()
  late String viagemId;

  late String tipo; // ABASTECIMENTO, ALIMENTACAO, MANUTENCAO, PEDAGIO, OUTROS
  late double valorTotal;
  late DateTime data;

  String? local;
  String? numeroNota;
  String? chaveNfe;
  String? cnpjFornecedor;
  String? origemLeitura; // 'MANUAL', 'QR_CODE', 'OCR'
  double? latitude;
  double? longitude;
  double? precisaoGps;
  String? descricao;
  String? fotoAnexoLocalPath;
  String? fotoAnexoUrl;
  bool? fotoTiradaNoApp; // true se foi capturada diretamente pela câmera do app

  // Campos específicos de Abastecimento
  double? litros;
  double? valorLitro;
  String? tipoCombustivel;
  double? kmAtual;
  bool? tanqueCheio;

  // Discriminators das demais categorias
  String? tipoRefeicao;
  String? oficinaNome;
  String? pracaNome;

  // Conferência / Auditoria e Reembolso (sincronizado da API)
  bool? pagoPeloMotorista;
  String? statusAuditoria; // 'pendente', 'aprovada', 'reprovada'
  String? motivoReprovacao;

  // Para controle Offline-First
  @Index()
  late String statusSincronizacao; // 'criado', 'sincronizado', 'deletado', 'erro_validacao'
  String? motivoErroValidacao;
}
