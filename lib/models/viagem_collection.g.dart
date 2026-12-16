// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'viagem_collection.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetViagemCollectionCollection on Isar {
  IsarCollection<ViagemCollection> get viagemCollections => this.collection();
}

const ViagemCollectionSchema = CollectionSchema(
  name: r'ViagemCollection',
  id: -4688342346143694182,
  properties: {
    r'capacidadeUtilizada': PropertySchema(
      id: 0,
      name: r'capacidadeUtilizada',
      type: IsarType.double,
    ),
    r'dataFim': PropertySchema(
      id: 1,
      name: r'dataFim',
      type: IsarType.dateTime,
    ),
    r'dataInicio': PropertySchema(
      id: 2,
      name: r'dataInicio',
      type: IsarType.dateTime,
    ),
    r'descricao': PropertySchema(
      id: 3,
      name: r'descricao',
      type: IsarType.string,
    ),
    r'destinoCidade': PropertySchema(
      id: 4,
      name: r'destinoCidade',
      type: IsarType.string,
    ),
    r'destinoEstado': PropertySchema(
      id: 5,
      name: r'destinoEstado',
      type: IsarType.string,
    ),
    r'destinoLocalNome': PropertySchema(
      id: 6,
      name: r'destinoLocalNome',
      type: IsarType.string,
    ),
    r'kmFinal': PropertySchema(
      id: 7,
      name: r'kmFinal',
      type: IsarType.double,
    ),
    r'kmInicial': PropertySchema(
      id: 8,
      name: r'kmInicial',
      type: IsarType.double,
    ),
    r'localKmAnterior': PropertySchema(
      id: 9,
      name: r'localKmAnterior',
      type: IsarType.string,
    ),
    r'metaKmL': PropertySchema(
      id: 10,
      name: r'metaKmL',
      type: IsarType.double,
    ),
    r'metaKmPadrao': PropertySchema(
      id: 11,
      name: r'metaKmPadrao',
      type: IsarType.double,
    ),
    r'metaVersaoTabela': PropertySchema(
      id: 12,
      name: r'metaVersaoTabela',
      type: IsarType.string,
    ),
    r'motivoErroValidacao': PropertySchema(
      id: 13,
      name: r'motivoErroValidacao',
      type: IsarType.string,
    ),
    r'origemCidade': PropertySchema(
      id: 14,
      name: r'origemCidade',
      type: IsarType.string,
    ),
    r'origemEstado': PropertySchema(
      id: 15,
      name: r'origemEstado',
      type: IsarType.string,
    ),
    r'origemLocalNome': PropertySchema(
      id: 16,
      name: r'origemLocalNome',
      type: IsarType.string,
    ),
    r'pontoIntermediarioNome': PropertySchema(
      id: 17,
      name: r'pontoIntermediarioNome',
      type: IsarType.string,
    ),
    r'regimeCarga': PropertySchema(
      id: 18,
      name: r'regimeCarga',
      type: IsarType.string,
    ),
    r'rotaMetaId': PropertySchema(
      id: 19,
      name: r'rotaMetaId',
      type: IsarType.string,
    ),
    r'status': PropertySchema(
      id: 20,
      name: r'status',
      type: IsarType.string,
    ),
    r'statusSincronizacao': PropertySchema(
      id: 21,
      name: r'statusSincronizacao',
      type: IsarType.string,
    ),
    r'trechosJson': PropertySchema(
      id: 22,
      name: r'trechosJson',
      type: IsarType.string,
    ),
    r'unidadeCarga': PropertySchema(
      id: 23,
      name: r'unidadeCarga',
      type: IsarType.string,
    ),
    r'uuid': PropertySchema(
      id: 24,
      name: r'uuid',
      type: IsarType.string,
    ),
    r'valorAdiantamento': PropertySchema(
      id: 25,
      name: r'valorAdiantamento',
      type: IsarType.double,
    ),
    r'veiculoId': PropertySchema(
      id: 26,
      name: r'veiculoId',
      type: IsarType.string,
    ),
    r'veiculoModelo': PropertySchema(
      id: 27,
      name: r'veiculoModelo',
      type: IsarType.string,
    ),
    r'veiculoNumeroFrota': PropertySchema(
      id: 28,
      name: r'veiculoNumeroFrota',
      type: IsarType.string,
    ),
    r'veiculoPlaca': PropertySchema(
      id: 29,
      name: r'veiculoPlaca',
      type: IsarType.string,
    )
  },
  estimateSize: _viagemCollectionEstimateSize,
  serialize: _viagemCollectionSerialize,
  deserialize: _viagemCollectionDeserialize,
  deserializeProp: _viagemCollectionDeserializeProp,
  idName: r'id',
  indexes: {
    r'uuid': IndexSchema(
      id: 2134397340427724972,
      name: r'uuid',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'uuid',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'statusSincronizacao': IndexSchema(
      id: -7195281045241055754,
      name: r'statusSincronizacao',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'statusSincronizacao',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _viagemCollectionGetId,
  getLinks: _viagemCollectionGetLinks,
  attach: _viagemCollectionAttach,
  version: '3.1.0+1',
);

int _viagemCollectionEstimateSize(
  ViagemCollection object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.descricao;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.destinoCidade.length * 3;
  bytesCount += 3 + object.destinoEstado.length * 3;
  {
    final value = object.destinoLocalNome;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.localKmAnterior;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.metaVersaoTabela;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.motivoErroValidacao;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.origemCidade.length * 3;
  bytesCount += 3 + object.origemEstado.length * 3;
  {
    final value = object.origemLocalNome;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.pontoIntermediarioNome;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.regimeCarga;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.rotaMetaId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.status.length * 3;
  bytesCount += 3 + object.statusSincronizacao.length * 3;
  {
    final value = object.trechosJson;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.unidadeCarga;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.uuid.length * 3;
  {
    final value = object.veiculoId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.veiculoModelo;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.veiculoNumeroFrota;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.veiculoPlaca;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _viagemCollectionSerialize(
  ViagemCollection object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.capacidadeUtilizada);
  writer.writeDateTime(offsets[1], object.dataFim);
  writer.writeDateTime(offsets[2], object.dataInicio);
  writer.writeString(offsets[3], object.descricao);
  writer.writeString(offsets[4], object.destinoCidade);
  writer.writeString(offsets[5], object.destinoEstado);
  writer.writeString(offsets[6], object.destinoLocalNome);
  writer.writeDouble(offsets[7], object.kmFinal);
  writer.writeDouble(offsets[8], object.kmInicial);
  writer.writeString(offsets[9], object.localKmAnterior);
  writer.writeDouble(offsets[10], object.metaKmL);
  writer.writeDouble(offsets[11], object.metaKmPadrao);
  writer.writeString(offsets[12], object.metaVersaoTabela);
  writer.writeString(offsets[13], object.motivoErroValidacao);
  writer.writeString(offsets[14], object.origemCidade);
  writer.writeString(offsets[15], object.origemEstado);
  writer.writeString(offsets[16], object.origemLocalNome);
  writer.writeString(offsets[17], object.pontoIntermediarioNome);
  writer.writeString(offsets[18], object.regimeCarga);
  writer.writeString(offsets[19], object.rotaMetaId);
  writer.writeString(offsets[20], object.status);
  writer.writeString(offsets[21], object.statusSincronizacao);
  writer.writeString(offsets[22], object.trechosJson);
  writer.writeString(offsets[23], object.unidadeCarga);
  writer.writeString(offsets[24], object.uuid);
  writer.writeDouble(offsets[25], object.valorAdiantamento);
  writer.writeString(offsets[26], object.veiculoId);
  writer.writeString(offsets[27], object.veiculoModelo);
  writer.writeString(offsets[28], object.veiculoNumeroFrota);
  writer.writeString(offsets[29], object.veiculoPlaca);
}

ViagemCollection _viagemCollectionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ViagemCollection();
  object.capacidadeUtilizada = reader.readDoubleOrNull(offsets[0]);
  object.dataFim = reader.readDateTimeOrNull(offsets[1]);
  object.dataInicio = reader.readDateTime(offsets[2]);
  object.descricao = reader.readStringOrNull(offsets[3]);
  object.destinoCidade = reader.readString(offsets[4]);
  object.destinoEstado = reader.readString(offsets[5]);
  object.destinoLocalNome = reader.readStringOrNull(offsets[6]);
  object.id = id;
  object.kmFinal = reader.readDoubleOrNull(offsets[7]);
  object.kmInicial = reader.readDouble(offsets[8]);
  object.localKmAnterior = reader.readStringOrNull(offsets[9]);
  object.metaKmL = reader.readDoubleOrNull(offsets[10]);
  object.metaKmPadrao = reader.readDoubleOrNull(offsets[11]);
  object.metaVersaoTabela = reader.readStringOrNull(offsets[12]);
  object.motivoErroValidacao = reader.readStringOrNull(offsets[13]);
  object.origemCidade = reader.readString(offsets[14]);
  object.origemEstado = reader.readString(offsets[15]);
  object.origemLocalNome = reader.readStringOrNull(offsets[16]);
  object.pontoIntermediarioNome = reader.readStringOrNull(offsets[17]);
  object.regimeCarga = reader.readStringOrNull(offsets[18]);
  object.rotaMetaId = reader.readStringOrNull(offsets[19]);
  object.status = reader.readString(offsets[20]);
  object.statusSincronizacao = reader.readString(offsets[21]);
  object.trechosJson = reader.readStringOrNull(offsets[22]);
  object.unidadeCarga = reader.readStringOrNull(offsets[23]);
  object.uuid = reader.readString(offsets[24]);
  object.valorAdiantamento = reader.readDoubleOrNull(offsets[25]);
  object.veiculoId = reader.readStringOrNull(offsets[26]);
  object.veiculoModelo = reader.readStringOrNull(offsets[27]);
  object.veiculoNumeroFrota = reader.readStringOrNull(offsets[28]);
  object.veiculoPlaca = reader.readStringOrNull(offsets[29]);
  return object;
}

P _viagemCollectionDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDoubleOrNull(offset)) as P;
    case 1:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 2:
      return (reader.readDateTime(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readStringOrNull(offset)) as P;
    case 7:
      return (reader.readDoubleOrNull(offset)) as P;
    case 8:
      return (reader.readDouble(offset)) as P;
    case 9:
      return (reader.readStringOrNull(offset)) as P;
    case 10:
      return (reader.readDoubleOrNull(offset)) as P;
    case 11:
      return (reader.readDoubleOrNull(offset)) as P;
    case 12:
      return (reader.readStringOrNull(offset)) as P;
    case 13:
      return (reader.readStringOrNull(offset)) as P;
    case 14:
      return (reader.readString(offset)) as P;
    case 15:
      return (reader.readString(offset)) as P;
    case 16:
      return (reader.readStringOrNull(offset)) as P;
    case 17:
      return (reader.readStringOrNull(offset)) as P;
    case 18:
      return (reader.readStringOrNull(offset)) as P;
    case 19:
      return (reader.readStringOrNull(offset)) as P;
    case 20:
      return (reader.readString(offset)) as P;
    case 21:
      return (reader.readString(offset)) as P;
    case 22:
      return (reader.readStringOrNull(offset)) as P;
    case 23:
      return (reader.readStringOrNull(offset)) as P;
    case 24:
      return (reader.readString(offset)) as P;
    case 25:
      return (reader.readDoubleOrNull(offset)) as P;
    case 26:
      return (reader.readStringOrNull(offset)) as P;
    case 27:
      return (reader.readStringOrNull(offset)) as P;
    case 28:
      return (reader.readStringOrNull(offset)) as P;
    case 29:
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _viagemCollectionGetId(ViagemCollection object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _viagemCollectionGetLinks(ViagemCollection object) {
  return [];
}

void _viagemCollectionAttach(
    IsarCollection<dynamic> col, Id id, ViagemCollection object) {
  object.id = id;
}

extension ViagemCollectionByIndex on IsarCollection<ViagemCollection> {
  Future<ViagemCollection?> getByUuid(String uuid) {
    return getByIndex(r'uuid', [uuid]);
  }

  ViagemCollection? getByUuidSync(String uuid) {
    return getByIndexSync(r'uuid', [uuid]);
  }

  Future<bool> deleteByUuid(String uuid) {
    return deleteByIndex(r'uuid', [uuid]);
  }

  bool deleteByUuidSync(String uuid) {
    return deleteByIndexSync(r'uuid', [uuid]);
  }

  Future<List<ViagemCollection?>> getAllByUuid(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return getAllByIndex(r'uuid', values);
  }

  List<ViagemCollection?> getAllByUuidSync(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'uuid', values);
  }

  Future<int> deleteAllByUuid(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'uuid', values);
  }

  int deleteAllByUuidSync(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'uuid', values);
  }

  Future<Id> putByUuid(ViagemCollection object) {
    return putByIndex(r'uuid', object);
  }

  Id putByUuidSync(ViagemCollection object, {bool saveLinks = true}) {
    return putByIndexSync(r'uuid', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByUuid(List<ViagemCollection> objects) {
    return putAllByIndex(r'uuid', objects);
  }

  List<Id> putAllByUuidSync(List<ViagemCollection> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'uuid', objects, saveLinks: saveLinks);
  }
}

extension ViagemCollectionQueryWhereSort
    on QueryBuilder<ViagemCollection, ViagemCollection, QWhere> {
  QueryBuilder<ViagemCollection, ViagemCollection, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ViagemCollectionQueryWhere
    on QueryBuilder<ViagemCollection, ViagemCollection, QWhereClause> {
  QueryBuilder<ViagemCollection, ViagemCollection, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterWhereClause>
      idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterWhereClause>
      uuidEqualTo(String uuid) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'uuid',
        value: [uuid],
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterWhereClause>
      uuidNotEqualTo(String uuid) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uuid',
              lower: [],
              upper: [uuid],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uuid',
              lower: [uuid],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uuid',
              lower: [uuid],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uuid',
              lower: [],
              upper: [uuid],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterWhereClause>
      statusSincronizacaoEqualTo(String statusSincronizacao) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'statusSincronizacao',
        value: [statusSincronizacao],
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterWhereClause>
      statusSincronizacaoNotEqualTo(String statusSincronizacao) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'statusSincronizacao',
              lower: [],
              upper: [statusSincronizacao],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'statusSincronizacao',
              lower: [statusSincronizacao],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'statusSincronizacao',
              lower: [statusSincronizacao],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'statusSincronizacao',
              lower: [],
              upper: [statusSincronizacao],
              includeUpper: false,
            ));
      }
    });
  }
}

extension ViagemCollectionQueryFilter
    on QueryBuilder<ViagemCollection, ViagemCollection, QFilterCondition> {
  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      capacidadeUtilizadaIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'capacidadeUtilizada',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      capacidadeUtilizadaIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'capacidadeUtilizada',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      capacidadeUtilizadaEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'capacidadeUtilizada',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      capacidadeUtilizadaGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'capacidadeUtilizada',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      capacidadeUtilizadaLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'capacidadeUtilizada',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      capacidadeUtilizadaBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'capacidadeUtilizada',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      dataFimIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'dataFim',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      dataFimIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'dataFim',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      dataFimEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'dataFim',
        value: value,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      dataFimGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'dataFim',
        value: value,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      dataFimLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'dataFim',
        value: value,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      dataFimBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'dataFim',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      dataInicioEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'dataInicio',
        value: value,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      dataInicioGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'dataInicio',
        value: value,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      dataInicioLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'dataInicio',
        value: value,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      dataInicioBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'dataInicio',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      descricaoIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'descricao',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      descricaoIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'descricao',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      descricaoEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'descricao',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      descricaoGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'descricao',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      descricaoLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'descricao',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      descricaoBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'descricao',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      descricaoStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'descricao',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      descricaoEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'descricao',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      descricaoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'descricao',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      descricaoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'descricao',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      descricaoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'descricao',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      descricaoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'descricao',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoCidadeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'destinoCidade',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoCidadeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'destinoCidade',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoCidadeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'destinoCidade',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoCidadeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'destinoCidade',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoCidadeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'destinoCidade',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoCidadeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'destinoCidade',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoCidadeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'destinoCidade',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoCidadeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'destinoCidade',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoCidadeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'destinoCidade',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoCidadeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'destinoCidade',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoEstadoEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'destinoEstado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoEstadoGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'destinoEstado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoEstadoLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'destinoEstado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoEstadoBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'destinoEstado',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoEstadoStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'destinoEstado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoEstadoEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'destinoEstado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoEstadoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'destinoEstado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoEstadoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'destinoEstado',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoEstadoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'destinoEstado',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoEstadoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'destinoEstado',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoLocalNomeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'destinoLocalNome',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoLocalNomeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'destinoLocalNome',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoLocalNomeEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'destinoLocalNome',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoLocalNomeGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'destinoLocalNome',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoLocalNomeLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'destinoLocalNome',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoLocalNomeBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'destinoLocalNome',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoLocalNomeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'destinoLocalNome',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoLocalNomeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'destinoLocalNome',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoLocalNomeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'destinoLocalNome',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoLocalNomeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'destinoLocalNome',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoLocalNomeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'destinoLocalNome',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      destinoLocalNomeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'destinoLocalNome',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      kmFinalIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'kmFinal',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      kmFinalIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'kmFinal',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      kmFinalEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'kmFinal',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      kmFinalGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'kmFinal',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      kmFinalLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'kmFinal',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      kmFinalBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'kmFinal',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      kmInicialEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'kmInicial',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      kmInicialGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'kmInicial',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      kmInicialLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'kmInicial',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      kmInicialBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'kmInicial',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      localKmAnteriorIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'localKmAnterior',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      localKmAnteriorIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'localKmAnterior',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      localKmAnteriorEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'localKmAnterior',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      localKmAnteriorGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'localKmAnterior',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      localKmAnteriorLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'localKmAnterior',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      localKmAnteriorBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'localKmAnterior',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      localKmAnteriorStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'localKmAnterior',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      localKmAnteriorEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'localKmAnterior',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      localKmAnteriorContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'localKmAnterior',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      localKmAnteriorMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'localKmAnterior',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      localKmAnteriorIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'localKmAnterior',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      localKmAnteriorIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'localKmAnterior',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaKmLIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'metaKmL',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaKmLIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'metaKmL',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaKmLEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'metaKmL',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaKmLGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'metaKmL',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaKmLLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'metaKmL',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaKmLBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'metaKmL',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaKmPadraoIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'metaKmPadrao',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaKmPadraoIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'metaKmPadrao',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaKmPadraoEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'metaKmPadrao',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaKmPadraoGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'metaKmPadrao',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaKmPadraoLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'metaKmPadrao',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaKmPadraoBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'metaKmPadrao',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaVersaoTabelaIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'metaVersaoTabela',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaVersaoTabelaIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'metaVersaoTabela',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaVersaoTabelaEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'metaVersaoTabela',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaVersaoTabelaGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'metaVersaoTabela',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaVersaoTabelaLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'metaVersaoTabela',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaVersaoTabelaBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'metaVersaoTabela',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaVersaoTabelaStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'metaVersaoTabela',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaVersaoTabelaEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'metaVersaoTabela',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaVersaoTabelaContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'metaVersaoTabela',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaVersaoTabelaMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'metaVersaoTabela',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaVersaoTabelaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'metaVersaoTabela',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      metaVersaoTabelaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'metaVersaoTabela',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      motivoErroValidacaoIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'motivoErroValidacao',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      motivoErroValidacaoIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'motivoErroValidacao',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      motivoErroValidacaoEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'motivoErroValidacao',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      motivoErroValidacaoGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'motivoErroValidacao',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      motivoErroValidacaoLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'motivoErroValidacao',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      motivoErroValidacaoBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'motivoErroValidacao',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      motivoErroValidacaoStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'motivoErroValidacao',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      motivoErroValidacaoEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'motivoErroValidacao',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      motivoErroValidacaoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'motivoErroValidacao',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      motivoErroValidacaoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'motivoErroValidacao',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      motivoErroValidacaoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'motivoErroValidacao',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      motivoErroValidacaoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'motivoErroValidacao',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemCidadeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'origemCidade',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemCidadeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'origemCidade',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemCidadeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'origemCidade',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemCidadeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'origemCidade',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemCidadeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'origemCidade',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemCidadeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'origemCidade',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemCidadeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'origemCidade',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemCidadeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'origemCidade',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemCidadeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'origemCidade',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemCidadeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'origemCidade',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemEstadoEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'origemEstado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemEstadoGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'origemEstado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemEstadoLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'origemEstado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemEstadoBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'origemEstado',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemEstadoStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'origemEstado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemEstadoEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'origemEstado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemEstadoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'origemEstado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemEstadoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'origemEstado',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemEstadoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'origemEstado',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemEstadoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'origemEstado',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemLocalNomeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'origemLocalNome',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemLocalNomeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'origemLocalNome',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemLocalNomeEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'origemLocalNome',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemLocalNomeGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'origemLocalNome',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemLocalNomeLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'origemLocalNome',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemLocalNomeBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'origemLocalNome',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemLocalNomeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'origemLocalNome',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemLocalNomeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'origemLocalNome',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemLocalNomeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'origemLocalNome',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemLocalNomeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'origemLocalNome',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemLocalNomeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'origemLocalNome',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      origemLocalNomeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'origemLocalNome',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      pontoIntermediarioNomeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'pontoIntermediarioNome',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      pontoIntermediarioNomeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'pontoIntermediarioNome',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      pontoIntermediarioNomeEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pontoIntermediarioNome',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      pontoIntermediarioNomeGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'pontoIntermediarioNome',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      pontoIntermediarioNomeLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'pontoIntermediarioNome',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      pontoIntermediarioNomeBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'pontoIntermediarioNome',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      pontoIntermediarioNomeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'pontoIntermediarioNome',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      pontoIntermediarioNomeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'pontoIntermediarioNome',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      pontoIntermediarioNomeContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'pontoIntermediarioNome',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      pontoIntermediarioNomeMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'pontoIntermediarioNome',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      pontoIntermediarioNomeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pontoIntermediarioNome',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      pontoIntermediarioNomeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'pontoIntermediarioNome',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      regimeCargaIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'regimeCarga',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      regimeCargaIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'regimeCarga',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      regimeCargaEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'regimeCarga',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      regimeCargaGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'regimeCarga',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      regimeCargaLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'regimeCarga',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      regimeCargaBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'regimeCarga',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      regimeCargaStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'regimeCarga',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      regimeCargaEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'regimeCarga',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      regimeCargaContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'regimeCarga',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      regimeCargaMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'regimeCarga',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      regimeCargaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'regimeCarga',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      regimeCargaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'regimeCarga',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      rotaMetaIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'rotaMetaId',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      rotaMetaIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'rotaMetaId',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      rotaMetaIdEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'rotaMetaId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      rotaMetaIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'rotaMetaId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      rotaMetaIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'rotaMetaId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      rotaMetaIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'rotaMetaId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      rotaMetaIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'rotaMetaId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      rotaMetaIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'rotaMetaId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      rotaMetaIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'rotaMetaId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      rotaMetaIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'rotaMetaId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      rotaMetaIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'rotaMetaId',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      rotaMetaIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'rotaMetaId',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      statusEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      statusGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      statusLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      statusBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'status',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      statusStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      statusEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      statusContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      statusMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'status',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      statusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'status',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      statusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'status',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      statusSincronizacaoEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'statusSincronizacao',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      statusSincronizacaoGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'statusSincronizacao',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      statusSincronizacaoLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'statusSincronizacao',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      statusSincronizacaoBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'statusSincronizacao',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      statusSincronizacaoStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'statusSincronizacao',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      statusSincronizacaoEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'statusSincronizacao',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      statusSincronizacaoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'statusSincronizacao',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      statusSincronizacaoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'statusSincronizacao',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      statusSincronizacaoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'statusSincronizacao',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      statusSincronizacaoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'statusSincronizacao',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      trechosJsonIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'trechosJson',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      trechosJsonIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'trechosJson',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      trechosJsonEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'trechosJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      trechosJsonGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'trechosJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      trechosJsonLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'trechosJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      trechosJsonBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'trechosJson',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      trechosJsonStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'trechosJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      trechosJsonEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'trechosJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      trechosJsonContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'trechosJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      trechosJsonMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'trechosJson',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      trechosJsonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'trechosJson',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      trechosJsonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'trechosJson',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      unidadeCargaIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'unidadeCarga',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      unidadeCargaIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'unidadeCarga',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      unidadeCargaEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'unidadeCarga',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      unidadeCargaGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'unidadeCarga',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      unidadeCargaLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'unidadeCarga',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      unidadeCargaBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'unidadeCarga',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      unidadeCargaStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'unidadeCarga',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      unidadeCargaEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'unidadeCarga',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      unidadeCargaContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'unidadeCarga',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      unidadeCargaMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'unidadeCarga',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      unidadeCargaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'unidadeCarga',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      unidadeCargaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'unidadeCarga',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      uuidEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      uuidGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      uuidLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      uuidBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'uuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      uuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      uuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      uuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      uuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'uuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      uuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      uuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      valorAdiantamentoIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'valorAdiantamento',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      valorAdiantamentoIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'valorAdiantamento',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      valorAdiantamentoEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'valorAdiantamento',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      valorAdiantamentoGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'valorAdiantamento',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      valorAdiantamentoLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'valorAdiantamento',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      valorAdiantamentoBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'valorAdiantamento',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'veiculoId',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'veiculoId',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoIdEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'veiculoId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'veiculoId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'veiculoId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'veiculoId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'veiculoId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'veiculoId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'veiculoId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'veiculoId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'veiculoId',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'veiculoId',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoModeloIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'veiculoModelo',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoModeloIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'veiculoModelo',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoModeloEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'veiculoModelo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoModeloGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'veiculoModelo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoModeloLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'veiculoModelo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoModeloBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'veiculoModelo',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoModeloStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'veiculoModelo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoModeloEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'veiculoModelo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoModeloContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'veiculoModelo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoModeloMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'veiculoModelo',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoModeloIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'veiculoModelo',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoModeloIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'veiculoModelo',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoNumeroFrotaIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'veiculoNumeroFrota',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoNumeroFrotaIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'veiculoNumeroFrota',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoNumeroFrotaEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'veiculoNumeroFrota',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoNumeroFrotaGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'veiculoNumeroFrota',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoNumeroFrotaLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'veiculoNumeroFrota',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoNumeroFrotaBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'veiculoNumeroFrota',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoNumeroFrotaStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'veiculoNumeroFrota',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoNumeroFrotaEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'veiculoNumeroFrota',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoNumeroFrotaContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'veiculoNumeroFrota',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoNumeroFrotaMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'veiculoNumeroFrota',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoNumeroFrotaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'veiculoNumeroFrota',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoNumeroFrotaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'veiculoNumeroFrota',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoPlacaIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'veiculoPlaca',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoPlacaIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'veiculoPlaca',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoPlacaEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'veiculoPlaca',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoPlacaGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'veiculoPlaca',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoPlacaLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'veiculoPlaca',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoPlacaBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'veiculoPlaca',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoPlacaStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'veiculoPlaca',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoPlacaEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'veiculoPlaca',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoPlacaContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'veiculoPlaca',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoPlacaMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'veiculoPlaca',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoPlacaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'veiculoPlaca',
        value: '',
      ));
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterFilterCondition>
      veiculoPlacaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'veiculoPlaca',
        value: '',
      ));
    });
  }
}

extension ViagemCollectionQueryObject
    on QueryBuilder<ViagemCollection, ViagemCollection, QFilterCondition> {}

extension ViagemCollectionQueryLinks
    on QueryBuilder<ViagemCollection, ViagemCollection, QFilterCondition> {}

extension ViagemCollectionQuerySortBy
    on QueryBuilder<ViagemCollection, ViagemCollection, QSortBy> {
  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByCapacidadeUtilizada() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'capacidadeUtilizada', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByCapacidadeUtilizadaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'capacidadeUtilizada', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByDataFim() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dataFim', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByDataFimDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dataFim', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByDataInicio() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dataInicio', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByDataInicioDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dataInicio', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByDescricao() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'descricao', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByDescricaoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'descricao', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByDestinoCidade() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoCidade', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByDestinoCidadeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoCidade', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByDestinoEstado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoEstado', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByDestinoEstadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoEstado', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByDestinoLocalNome() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoLocalNome', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByDestinoLocalNomeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoLocalNome', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByKmFinal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kmFinal', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByKmFinalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kmFinal', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByKmInicial() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kmInicial', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByKmInicialDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kmInicial', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByLocalKmAnterior() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localKmAnterior', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByLocalKmAnteriorDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localKmAnterior', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByMetaKmL() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'metaKmL', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByMetaKmLDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'metaKmL', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByMetaKmPadrao() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'metaKmPadrao', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByMetaKmPadraoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'metaKmPadrao', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByMetaVersaoTabela() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'metaVersaoTabela', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByMetaVersaoTabelaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'metaVersaoTabela', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByMotivoErroValidacao() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'motivoErroValidacao', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByMotivoErroValidacaoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'motivoErroValidacao', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByOrigemCidade() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemCidade', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByOrigemCidadeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemCidade', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByOrigemEstado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemEstado', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByOrigemEstadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemEstado', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByOrigemLocalNome() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemLocalNome', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByOrigemLocalNomeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemLocalNome', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByPontoIntermediarioNome() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pontoIntermediarioNome', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByPontoIntermediarioNomeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pontoIntermediarioNome', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByRegimeCarga() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'regimeCarga', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByRegimeCargaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'regimeCarga', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByRotaMetaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rotaMetaId', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByRotaMetaIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rotaMetaId', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByStatusSincronizacao() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'statusSincronizacao', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByStatusSincronizacaoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'statusSincronizacao', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByTrechosJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'trechosJson', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByTrechosJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'trechosJson', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByUnidadeCarga() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unidadeCarga', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByUnidadeCargaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unidadeCarga', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy> sortByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByValorAdiantamento() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'valorAdiantamento', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByValorAdiantamentoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'valorAdiantamento', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByVeiculoId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'veiculoId', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByVeiculoIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'veiculoId', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByVeiculoModelo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'veiculoModelo', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByVeiculoModeloDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'veiculoModelo', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByVeiculoNumeroFrota() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'veiculoNumeroFrota', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByVeiculoNumeroFrotaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'veiculoNumeroFrota', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByVeiculoPlaca() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'veiculoPlaca', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      sortByVeiculoPlacaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'veiculoPlaca', Sort.desc);
    });
  }
}

extension ViagemCollectionQuerySortThenBy
    on QueryBuilder<ViagemCollection, ViagemCollection, QSortThenBy> {
  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByCapacidadeUtilizada() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'capacidadeUtilizada', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByCapacidadeUtilizadaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'capacidadeUtilizada', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByDataFim() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dataFim', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByDataFimDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dataFim', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByDataInicio() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dataInicio', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByDataInicioDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dataInicio', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByDescricao() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'descricao', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByDescricaoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'descricao', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByDestinoCidade() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoCidade', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByDestinoCidadeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoCidade', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByDestinoEstado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoEstado', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByDestinoEstadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoEstado', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByDestinoLocalNome() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoLocalNome', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByDestinoLocalNomeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoLocalNome', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByKmFinal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kmFinal', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByKmFinalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kmFinal', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByKmInicial() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kmInicial', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByKmInicialDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kmInicial', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByLocalKmAnterior() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localKmAnterior', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByLocalKmAnteriorDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localKmAnterior', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByMetaKmL() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'metaKmL', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByMetaKmLDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'metaKmL', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByMetaKmPadrao() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'metaKmPadrao', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByMetaKmPadraoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'metaKmPadrao', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByMetaVersaoTabela() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'metaVersaoTabela', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByMetaVersaoTabelaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'metaVersaoTabela', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByMotivoErroValidacao() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'motivoErroValidacao', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByMotivoErroValidacaoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'motivoErroValidacao', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByOrigemCidade() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemCidade', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByOrigemCidadeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemCidade', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByOrigemEstado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemEstado', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByOrigemEstadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemEstado', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByOrigemLocalNome() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemLocalNome', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByOrigemLocalNomeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemLocalNome', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByPontoIntermediarioNome() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pontoIntermediarioNome', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByPontoIntermediarioNomeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pontoIntermediarioNome', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByRegimeCarga() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'regimeCarga', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByRegimeCargaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'regimeCarga', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByRotaMetaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rotaMetaId', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByRotaMetaIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rotaMetaId', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByStatusSincronizacao() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'statusSincronizacao', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByStatusSincronizacaoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'statusSincronizacao', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByTrechosJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'trechosJson', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByTrechosJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'trechosJson', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByUnidadeCarga() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unidadeCarga', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByUnidadeCargaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unidadeCarga', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy> thenByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByValorAdiantamento() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'valorAdiantamento', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByValorAdiantamentoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'valorAdiantamento', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByVeiculoId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'veiculoId', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByVeiculoIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'veiculoId', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByVeiculoModelo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'veiculoModelo', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByVeiculoModeloDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'veiculoModelo', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByVeiculoNumeroFrota() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'veiculoNumeroFrota', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByVeiculoNumeroFrotaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'veiculoNumeroFrota', Sort.desc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByVeiculoPlaca() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'veiculoPlaca', Sort.asc);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QAfterSortBy>
      thenByVeiculoPlacaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'veiculoPlaca', Sort.desc);
    });
  }
}

extension ViagemCollectionQueryWhereDistinct
    on QueryBuilder<ViagemCollection, ViagemCollection, QDistinct> {
  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByCapacidadeUtilizada() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'capacidadeUtilizada');
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByDataFim() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'dataFim');
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByDataInicio() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'dataInicio');
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByDescricao({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'descricao', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByDestinoCidade({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'destinoCidade',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByDestinoEstado({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'destinoEstado',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByDestinoLocalNome({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'destinoLocalNome',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByKmFinal() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'kmFinal');
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByKmInicial() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'kmInicial');
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByLocalKmAnterior({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'localKmAnterior',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByMetaKmL() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'metaKmL');
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByMetaKmPadrao() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'metaKmPadrao');
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByMetaVersaoTabela({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'metaVersaoTabela',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByMotivoErroValidacao({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'motivoErroValidacao',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByOrigemCidade({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'origemCidade', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByOrigemEstado({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'origemEstado', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByOrigemLocalNome({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'origemLocalNome',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByPontoIntermediarioNome({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'pontoIntermediarioNome',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByRegimeCarga({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'regimeCarga', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByRotaMetaId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'rotaMetaId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct> distinctByStatus(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByStatusSincronizacao({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'statusSincronizacao',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByTrechosJson({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'trechosJson', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByUnidadeCarga({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'unidadeCarga', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct> distinctByUuid(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'uuid', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByValorAdiantamento() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'valorAdiantamento');
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByVeiculoId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'veiculoId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByVeiculoModelo({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'veiculoModelo',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByVeiculoNumeroFrota({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'veiculoNumeroFrota',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ViagemCollection, ViagemCollection, QDistinct>
      distinctByVeiculoPlaca({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'veiculoPlaca', caseSensitive: caseSensitive);
    });
  }
}

extension ViagemCollectionQueryProperty
    on QueryBuilder<ViagemCollection, ViagemCollection, QQueryProperty> {
  QueryBuilder<ViagemCollection, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ViagemCollection, double?, QQueryOperations>
      capacidadeUtilizadaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'capacidadeUtilizada');
    });
  }

  QueryBuilder<ViagemCollection, DateTime?, QQueryOperations>
      dataFimProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'dataFim');
    });
  }

  QueryBuilder<ViagemCollection, DateTime, QQueryOperations>
      dataInicioProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'dataInicio');
    });
  }

  QueryBuilder<ViagemCollection, String?, QQueryOperations>
      descricaoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'descricao');
    });
  }

  QueryBuilder<ViagemCollection, String, QQueryOperations>
      destinoCidadeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'destinoCidade');
    });
  }

  QueryBuilder<ViagemCollection, String, QQueryOperations>
      destinoEstadoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'destinoEstado');
    });
  }

  QueryBuilder<ViagemCollection, String?, QQueryOperations>
      destinoLocalNomeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'destinoLocalNome');
    });
  }

  QueryBuilder<ViagemCollection, double?, QQueryOperations> kmFinalProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'kmFinal');
    });
  }

  QueryBuilder<ViagemCollection, double, QQueryOperations> kmInicialProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'kmInicial');
    });
  }

  QueryBuilder<ViagemCollection, String?, QQueryOperations>
      localKmAnteriorProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'localKmAnterior');
    });
  }

  QueryBuilder<ViagemCollection, double?, QQueryOperations> metaKmLProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'metaKmL');
    });
  }

  QueryBuilder<ViagemCollection, double?, QQueryOperations>
      metaKmPadraoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'metaKmPadrao');
    });
  }

  QueryBuilder<ViagemCollection, String?, QQueryOperations>
      metaVersaoTabelaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'metaVersaoTabela');
    });
  }

  QueryBuilder<ViagemCollection, String?, QQueryOperations>
      motivoErroValidacaoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'motivoErroValidacao');
    });
  }

  QueryBuilder<ViagemCollection, String, QQueryOperations>
      origemCidadeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'origemCidade');
    });
  }

  QueryBuilder<ViagemCollection, String, QQueryOperations>
      origemEstadoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'origemEstado');
    });
  }

  QueryBuilder<ViagemCollection, String?, QQueryOperations>
      origemLocalNomeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'origemLocalNome');
    });
  }

  QueryBuilder<ViagemCollection, String?, QQueryOperations>
      pontoIntermediarioNomeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'pontoIntermediarioNome');
    });
  }

  QueryBuilder<ViagemCollection, String?, QQueryOperations>
      regimeCargaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'regimeCarga');
    });
  }

  QueryBuilder<ViagemCollection, String?, QQueryOperations>
      rotaMetaIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'rotaMetaId');
    });
  }

  QueryBuilder<ViagemCollection, String, QQueryOperations> statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }

  QueryBuilder<ViagemCollection, String, QQueryOperations>
      statusSincronizacaoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'statusSincronizacao');
    });
  }

  QueryBuilder<ViagemCollection, String?, QQueryOperations>
      trechosJsonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'trechosJson');
    });
  }

  QueryBuilder<ViagemCollection, String?, QQueryOperations>
      unidadeCargaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'unidadeCarga');
    });
  }

  QueryBuilder<ViagemCollection, String, QQueryOperations> uuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'uuid');
    });
  }

  QueryBuilder<ViagemCollection, double?, QQueryOperations>
      valorAdiantamentoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'valorAdiantamento');
    });
  }

  QueryBuilder<ViagemCollection, String?, QQueryOperations>
      veiculoIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'veiculoId');
    });
  }

  QueryBuilder<ViagemCollection, String?, QQueryOperations>
      veiculoModeloProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'veiculoModelo');
    });
  }

  QueryBuilder<ViagemCollection, String?, QQueryOperations>
      veiculoNumeroFrotaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'veiculoNumeroFrota');
    });
  }

  QueryBuilder<ViagemCollection, String?, QQueryOperations>
      veiculoPlacaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'veiculoPlaca');
    });
  }
}
