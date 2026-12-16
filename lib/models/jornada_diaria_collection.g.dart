// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'jornada_diaria_collection.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetJornadaDiariaCollectionCollection on Isar {
  IsarCollection<JornadaDiariaCollection> get jornadaDiariaCollections =>
      this.collection();
}

const JornadaDiariaCollectionSchema = CollectionSchema(
  name: r'JornadaDiariaCollection',
  id: 4880450697280913281,
  properties: {
    r'cicloReferencia': PropertySchema(
      id: 0,
      name: r'cicloReferencia',
      type: IsarType.string,
    ),
    r'cidadeFolga': PropertySchema(
      id: 1,
      name: r'cidadeFolga',
      type: IsarType.string,
    ),
    r'dataReferencia': PropertySchema(
      id: 2,
      name: r'dataReferencia',
      type: IsarType.string,
    ),
    r'eventosJson': PropertySchema(
      id: 3,
      name: r'eventosJson',
      type: IsarType.string,
    ),
    r'fechamentoRdvId': PropertySchema(
      id: 4,
      name: r'fechamentoRdvId',
      type: IsarType.string,
    ),
    r'inicioHora': PropertySchema(
      id: 5,
      name: r'inicioHora',
      type: IsarType.string,
    ),
    r'inicioKm': PropertySchema(
      id: 6,
      name: r'inicioKm',
      type: IsarType.double,
    ),
    r'inicioLocal': PropertySchema(
      id: 7,
      name: r'inicioLocal',
      type: IsarType.string,
    ),
    r'motivoErroValidacao': PropertySchema(
      id: 8,
      name: r'motivoErroValidacao',
      type: IsarType.string,
    ),
    r'observacoes': PropertySchema(
      id: 9,
      name: r'observacoes',
      type: IsarType.string,
    ),
    r'ocorrenciasJson': PropertySchema(
      id: 10,
      name: r'ocorrenciasJson',
      type: IsarType.string,
    ),
    r'pernoiteHora': PropertySchema(
      id: 11,
      name: r'pernoiteHora',
      type: IsarType.string,
    ),
    r'pernoiteKm': PropertySchema(
      id: 12,
      name: r'pernoiteKm',
      type: IsarType.double,
    ),
    r'pernoiteLocal': PropertySchema(
      id: 13,
      name: r'pernoiteLocal',
      type: IsarType.string,
    ),
    r'refeicaoInicio': PropertySchema(
      id: 14,
      name: r'refeicaoInicio',
      type: IsarType.string,
    ),
    r'refeicaoTermino': PropertySchema(
      id: 15,
      name: r'refeicaoTermino',
      type: IsarType.string,
    ),
    r'statusSincronizacao': PropertySchema(
      id: 16,
      name: r'statusSincronizacao',
      type: IsarType.string,
    ),
    r'tempoEsperaJson': PropertySchema(
      id: 17,
      name: r'tempoEsperaJson',
      type: IsarType.string,
    ),
    r'tipoDia': PropertySchema(
      id: 18,
      name: r'tipoDia',
      type: IsarType.string,
    ),
    r'uuid': PropertySchema(
      id: 19,
      name: r'uuid',
      type: IsarType.string,
    ),
    r'veiculoId': PropertySchema(
      id: 20,
      name: r'veiculoId',
      type: IsarType.string,
    ),
    r'viagemId': PropertySchema(
      id: 21,
      name: r'viagemId',
      type: IsarType.string,
    )
  },
  estimateSize: _jornadaDiariaCollectionEstimateSize,
  serialize: _jornadaDiariaCollectionSerialize,
  deserialize: _jornadaDiariaCollectionDeserialize,
  deserializeProp: _jornadaDiariaCollectionDeserializeProp,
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
    r'dataReferencia': IndexSchema(
      id: 842617341525594653,
      name: r'dataReferencia',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'dataReferencia',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'cicloReferencia': IndexSchema(
      id: -4226920736049579445,
      name: r'cicloReferencia',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'cicloReferencia',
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
  getId: _jornadaDiariaCollectionGetId,
  getLinks: _jornadaDiariaCollectionGetLinks,
  attach: _jornadaDiariaCollectionAttach,
  version: '3.1.0+1',
);

int _jornadaDiariaCollectionEstimateSize(
  JornadaDiariaCollection object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.cicloReferencia.length * 3;
  {
    final value = object.cidadeFolga;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.dataReferencia.length * 3;
  {
    final value = object.eventosJson;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.fechamentoRdvId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.inicioHora;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.inicioLocal;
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
  {
    final value = object.observacoes;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.ocorrenciasJson;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.pernoiteHora;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.pernoiteLocal;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.refeicaoInicio;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.refeicaoTermino;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.statusSincronizacao.length * 3;
  {
    final value = object.tempoEsperaJson;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.tipoDia.length * 3;
  bytesCount += 3 + object.uuid.length * 3;
  {
    final value = object.veiculoId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.viagemId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _jornadaDiariaCollectionSerialize(
  JornadaDiariaCollection object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.cicloReferencia);
  writer.writeString(offsets[1], object.cidadeFolga);
  writer.writeString(offsets[2], object.dataReferencia);
  writer.writeString(offsets[3], object.eventosJson);
  writer.writeString(offsets[4], object.fechamentoRdvId);
  writer.writeString(offsets[5], object.inicioHora);
  writer.writeDouble(offsets[6], object.inicioKm);
  writer.writeString(offsets[7], object.inicioLocal);
  writer.writeString(offsets[8], object.motivoErroValidacao);
  writer.writeString(offsets[9], object.observacoes);
  writer.writeString(offsets[10], object.ocorrenciasJson);
  writer.writeString(offsets[11], object.pernoiteHora);
  writer.writeDouble(offsets[12], object.pernoiteKm);
  writer.writeString(offsets[13], object.pernoiteLocal);
  writer.writeString(offsets[14], object.refeicaoInicio);
  writer.writeString(offsets[15], object.refeicaoTermino);
  writer.writeString(offsets[16], object.statusSincronizacao);
  writer.writeString(offsets[17], object.tempoEsperaJson);
  writer.writeString(offsets[18], object.tipoDia);
  writer.writeString(offsets[19], object.uuid);
  writer.writeString(offsets[20], object.veiculoId);
  writer.writeString(offsets[21], object.viagemId);
}

JornadaDiariaCollection _jornadaDiariaCollectionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = JornadaDiariaCollection();
  object.cicloReferencia = reader.readString(offsets[0]);
  object.cidadeFolga = reader.readStringOrNull(offsets[1]);
  object.dataReferencia = reader.readString(offsets[2]);
  object.eventosJson = reader.readStringOrNull(offsets[3]);
  object.fechamentoRdvId = reader.readStringOrNull(offsets[4]);
  object.id = id;
  object.inicioHora = reader.readStringOrNull(offsets[5]);
  object.inicioKm = reader.readDoubleOrNull(offsets[6]);
  object.inicioLocal = reader.readStringOrNull(offsets[7]);
  object.motivoErroValidacao = reader.readStringOrNull(offsets[8]);
  object.observacoes = reader.readStringOrNull(offsets[9]);
  object.ocorrenciasJson = reader.readStringOrNull(offsets[10]);
  object.pernoiteHora = reader.readStringOrNull(offsets[11]);
  object.pernoiteKm = reader.readDoubleOrNull(offsets[12]);
  object.pernoiteLocal = reader.readStringOrNull(offsets[13]);
  object.refeicaoInicio = reader.readStringOrNull(offsets[14]);
  object.refeicaoTermino = reader.readStringOrNull(offsets[15]);
  object.statusSincronizacao = reader.readString(offsets[16]);
  object.tempoEsperaJson = reader.readStringOrNull(offsets[17]);
  object.tipoDia = reader.readString(offsets[18]);
  object.uuid = reader.readString(offsets[19]);
  object.veiculoId = reader.readStringOrNull(offsets[20]);
  object.viagemId = reader.readStringOrNull(offsets[21]);
  return object;
}

P _jornadaDiariaCollectionDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readStringOrNull(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    case 5:
      return (reader.readStringOrNull(offset)) as P;
    case 6:
      return (reader.readDoubleOrNull(offset)) as P;
    case 7:
      return (reader.readStringOrNull(offset)) as P;
    case 8:
      return (reader.readStringOrNull(offset)) as P;
    case 9:
      return (reader.readStringOrNull(offset)) as P;
    case 10:
      return (reader.readStringOrNull(offset)) as P;
    case 11:
      return (reader.readStringOrNull(offset)) as P;
    case 12:
      return (reader.readDoubleOrNull(offset)) as P;
    case 13:
      return (reader.readStringOrNull(offset)) as P;
    case 14:
      return (reader.readStringOrNull(offset)) as P;
    case 15:
      return (reader.readStringOrNull(offset)) as P;
    case 16:
      return (reader.readString(offset)) as P;
    case 17:
      return (reader.readStringOrNull(offset)) as P;
    case 18:
      return (reader.readString(offset)) as P;
    case 19:
      return (reader.readString(offset)) as P;
    case 20:
      return (reader.readStringOrNull(offset)) as P;
    case 21:
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _jornadaDiariaCollectionGetId(JornadaDiariaCollection object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _jornadaDiariaCollectionGetLinks(
    JornadaDiariaCollection object) {
  return [];
}

void _jornadaDiariaCollectionAttach(
    IsarCollection<dynamic> col, Id id, JornadaDiariaCollection object) {
  object.id = id;
}

extension JornadaDiariaCollectionByIndex
    on IsarCollection<JornadaDiariaCollection> {
  Future<JornadaDiariaCollection?> getByUuid(String uuid) {
    return getByIndex(r'uuid', [uuid]);
  }

  JornadaDiariaCollection? getByUuidSync(String uuid) {
    return getByIndexSync(r'uuid', [uuid]);
  }

  Future<bool> deleteByUuid(String uuid) {
    return deleteByIndex(r'uuid', [uuid]);
  }

  bool deleteByUuidSync(String uuid) {
    return deleteByIndexSync(r'uuid', [uuid]);
  }

  Future<List<JornadaDiariaCollection?>> getAllByUuid(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return getAllByIndex(r'uuid', values);
  }

  List<JornadaDiariaCollection?> getAllByUuidSync(List<String> uuidValues) {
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

  Future<Id> putByUuid(JornadaDiariaCollection object) {
    return putByIndex(r'uuid', object);
  }

  Id putByUuidSync(JornadaDiariaCollection object, {bool saveLinks = true}) {
    return putByIndexSync(r'uuid', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByUuid(List<JornadaDiariaCollection> objects) {
    return putAllByIndex(r'uuid', objects);
  }

  List<Id> putAllByUuidSync(List<JornadaDiariaCollection> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'uuid', objects, saveLinks: saveLinks);
  }

  Future<JornadaDiariaCollection?> getByDataReferencia(String dataReferencia) {
    return getByIndex(r'dataReferencia', [dataReferencia]);
  }

  JornadaDiariaCollection? getByDataReferenciaSync(String dataReferencia) {
    return getByIndexSync(r'dataReferencia', [dataReferencia]);
  }

  Future<bool> deleteByDataReferencia(String dataReferencia) {
    return deleteByIndex(r'dataReferencia', [dataReferencia]);
  }

  bool deleteByDataReferenciaSync(String dataReferencia) {
    return deleteByIndexSync(r'dataReferencia', [dataReferencia]);
  }

  Future<List<JornadaDiariaCollection?>> getAllByDataReferencia(
      List<String> dataReferenciaValues) {
    final values = dataReferenciaValues.map((e) => [e]).toList();
    return getAllByIndex(r'dataReferencia', values);
  }

  List<JornadaDiariaCollection?> getAllByDataReferenciaSync(
      List<String> dataReferenciaValues) {
    final values = dataReferenciaValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'dataReferencia', values);
  }

  Future<int> deleteAllByDataReferencia(List<String> dataReferenciaValues) {
    final values = dataReferenciaValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'dataReferencia', values);
  }

  int deleteAllByDataReferenciaSync(List<String> dataReferenciaValues) {
    final values = dataReferenciaValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'dataReferencia', values);
  }

  Future<Id> putByDataReferencia(JornadaDiariaCollection object) {
    return putByIndex(r'dataReferencia', object);
  }

  Id putByDataReferenciaSync(JornadaDiariaCollection object,
      {bool saveLinks = true}) {
    return putByIndexSync(r'dataReferencia', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByDataReferencia(
      List<JornadaDiariaCollection> objects) {
    return putAllByIndex(r'dataReferencia', objects);
  }

  List<Id> putAllByDataReferenciaSync(List<JornadaDiariaCollection> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'dataReferencia', objects, saveLinks: saveLinks);
  }
}

extension JornadaDiariaCollectionQueryWhereSort
    on QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QWhere> {
  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterWhere>
      anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension JornadaDiariaCollectionQueryWhere on QueryBuilder<
    JornadaDiariaCollection, JornadaDiariaCollection, QWhereClause> {
  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterWhereClause> idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterWhereClause> idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterWhereClause> idBetween(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterWhereClause> uuidEqualTo(String uuid) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'uuid',
        value: [uuid],
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterWhereClause> uuidNotEqualTo(String uuid) {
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterWhereClause> dataReferenciaEqualTo(String dataReferencia) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'dataReferencia',
        value: [dataReferencia],
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterWhereClause> dataReferenciaNotEqualTo(String dataReferencia) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'dataReferencia',
              lower: [],
              upper: [dataReferencia],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'dataReferencia',
              lower: [dataReferencia],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'dataReferencia',
              lower: [dataReferencia],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'dataReferencia',
              lower: [],
              upper: [dataReferencia],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterWhereClause> cicloReferenciaEqualTo(String cicloReferencia) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'cicloReferencia',
        value: [cicloReferencia],
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterWhereClause> cicloReferenciaNotEqualTo(String cicloReferencia) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'cicloReferencia',
              lower: [],
              upper: [cicloReferencia],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'cicloReferencia',
              lower: [cicloReferencia],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'cicloReferencia',
              lower: [cicloReferencia],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'cicloReferencia',
              lower: [],
              upper: [cicloReferencia],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterWhereClause>
      statusSincronizacaoEqualTo(String statusSincronizacao) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'statusSincronizacao',
        value: [statusSincronizacao],
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterWhereClause>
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

extension JornadaDiariaCollectionQueryFilter on QueryBuilder<
    JornadaDiariaCollection, JornadaDiariaCollection, QFilterCondition> {
  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> cicloReferenciaEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cicloReferencia',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> cicloReferenciaGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cicloReferencia',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> cicloReferenciaLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cicloReferencia',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> cicloReferenciaBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cicloReferencia',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> cicloReferenciaStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'cicloReferencia',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> cicloReferenciaEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'cicloReferencia',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      cicloReferenciaContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'cicloReferencia',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      cicloReferenciaMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'cicloReferencia',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> cicloReferenciaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cicloReferencia',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> cicloReferenciaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'cicloReferencia',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> cidadeFolgaIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'cidadeFolga',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> cidadeFolgaIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'cidadeFolga',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> cidadeFolgaEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cidadeFolga',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> cidadeFolgaGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cidadeFolga',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> cidadeFolgaLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cidadeFolga',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> cidadeFolgaBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cidadeFolga',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> cidadeFolgaStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'cidadeFolga',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> cidadeFolgaEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'cidadeFolga',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      cidadeFolgaContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'cidadeFolga',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      cidadeFolgaMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'cidadeFolga',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> cidadeFolgaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cidadeFolga',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> cidadeFolgaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'cidadeFolga',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> dataReferenciaEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'dataReferencia',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> dataReferenciaGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'dataReferencia',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> dataReferenciaLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'dataReferencia',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> dataReferenciaBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'dataReferencia',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> dataReferenciaStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'dataReferencia',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> dataReferenciaEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'dataReferencia',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      dataReferenciaContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'dataReferencia',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      dataReferenciaMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'dataReferencia',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> dataReferenciaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'dataReferencia',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> dataReferenciaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'dataReferencia',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> eventosJsonIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'eventosJson',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> eventosJsonIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'eventosJson',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> eventosJsonEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'eventosJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> eventosJsonGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'eventosJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> eventosJsonLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'eventosJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> eventosJsonBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'eventosJson',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> eventosJsonStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'eventosJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> eventosJsonEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'eventosJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      eventosJsonContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'eventosJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      eventosJsonMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'eventosJson',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> eventosJsonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'eventosJson',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> eventosJsonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'eventosJson',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> fechamentoRdvIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'fechamentoRdvId',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> fechamentoRdvIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'fechamentoRdvId',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> fechamentoRdvIdEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fechamentoRdvId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> fechamentoRdvIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fechamentoRdvId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> fechamentoRdvIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fechamentoRdvId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> fechamentoRdvIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fechamentoRdvId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> fechamentoRdvIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'fechamentoRdvId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> fechamentoRdvIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'fechamentoRdvId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      fechamentoRdvIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'fechamentoRdvId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      fechamentoRdvIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'fechamentoRdvId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> fechamentoRdvIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fechamentoRdvId',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> fechamentoRdvIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'fechamentoRdvId',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> idLessThan(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> idBetween(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioHoraIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'inicioHora',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioHoraIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'inicioHora',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioHoraEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'inicioHora',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioHoraGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'inicioHora',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioHoraLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'inicioHora',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioHoraBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'inicioHora',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioHoraStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'inicioHora',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioHoraEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'inicioHora',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      inicioHoraContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'inicioHora',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      inicioHoraMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'inicioHora',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioHoraIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'inicioHora',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioHoraIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'inicioHora',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioKmIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'inicioKm',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioKmIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'inicioKm',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioKmEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'inicioKm',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioKmGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'inicioKm',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioKmLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'inicioKm',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioKmBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'inicioKm',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioLocalIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'inicioLocal',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioLocalIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'inicioLocal',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioLocalEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'inicioLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioLocalGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'inicioLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioLocalLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'inicioLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioLocalBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'inicioLocal',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioLocalStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'inicioLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioLocalEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'inicioLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      inicioLocalContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'inicioLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      inicioLocalMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'inicioLocal',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioLocalIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'inicioLocal',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> inicioLocalIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'inicioLocal',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> motivoErroValidacaoIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'motivoErroValidacao',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> motivoErroValidacaoIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'motivoErroValidacao',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> motivoErroValidacaoEqualTo(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> motivoErroValidacaoGreaterThan(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> motivoErroValidacaoLessThan(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> motivoErroValidacaoBetween(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> motivoErroValidacaoStartsWith(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> motivoErroValidacaoEndsWith(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      motivoErroValidacaoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'motivoErroValidacao',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      motivoErroValidacaoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'motivoErroValidacao',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> motivoErroValidacaoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'motivoErroValidacao',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> motivoErroValidacaoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'motivoErroValidacao',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> observacoesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'observacoes',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> observacoesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'observacoes',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> observacoesEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'observacoes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> observacoesGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'observacoes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> observacoesLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'observacoes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> observacoesBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'observacoes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> observacoesStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'observacoes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> observacoesEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'observacoes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      observacoesContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'observacoes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      observacoesMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'observacoes',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> observacoesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'observacoes',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> observacoesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'observacoes',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> ocorrenciasJsonIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'ocorrenciasJson',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> ocorrenciasJsonIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'ocorrenciasJson',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> ocorrenciasJsonEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ocorrenciasJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> ocorrenciasJsonGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'ocorrenciasJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> ocorrenciasJsonLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'ocorrenciasJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> ocorrenciasJsonBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'ocorrenciasJson',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> ocorrenciasJsonStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'ocorrenciasJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> ocorrenciasJsonEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'ocorrenciasJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      ocorrenciasJsonContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'ocorrenciasJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      ocorrenciasJsonMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'ocorrenciasJson',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> ocorrenciasJsonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ocorrenciasJson',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> ocorrenciasJsonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'ocorrenciasJson',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteHoraIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'pernoiteHora',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteHoraIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'pernoiteHora',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteHoraEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pernoiteHora',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteHoraGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'pernoiteHora',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteHoraLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'pernoiteHora',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteHoraBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'pernoiteHora',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteHoraStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'pernoiteHora',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteHoraEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'pernoiteHora',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      pernoiteHoraContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'pernoiteHora',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      pernoiteHoraMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'pernoiteHora',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteHoraIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pernoiteHora',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteHoraIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'pernoiteHora',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteKmIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'pernoiteKm',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteKmIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'pernoiteKm',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteKmEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pernoiteKm',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteKmGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'pernoiteKm',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteKmLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'pernoiteKm',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteKmBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'pernoiteKm',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteLocalIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'pernoiteLocal',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteLocalIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'pernoiteLocal',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteLocalEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pernoiteLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteLocalGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'pernoiteLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteLocalLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'pernoiteLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteLocalBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'pernoiteLocal',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteLocalStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'pernoiteLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteLocalEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'pernoiteLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      pernoiteLocalContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'pernoiteLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      pernoiteLocalMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'pernoiteLocal',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteLocalIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pernoiteLocal',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> pernoiteLocalIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'pernoiteLocal',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> refeicaoInicioIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'refeicaoInicio',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> refeicaoInicioIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'refeicaoInicio',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> refeicaoInicioEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'refeicaoInicio',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> refeicaoInicioGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'refeicaoInicio',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> refeicaoInicioLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'refeicaoInicio',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> refeicaoInicioBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'refeicaoInicio',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> refeicaoInicioStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'refeicaoInicio',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> refeicaoInicioEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'refeicaoInicio',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      refeicaoInicioContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'refeicaoInicio',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      refeicaoInicioMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'refeicaoInicio',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> refeicaoInicioIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'refeicaoInicio',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> refeicaoInicioIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'refeicaoInicio',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> refeicaoTerminoIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'refeicaoTermino',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> refeicaoTerminoIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'refeicaoTermino',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> refeicaoTerminoEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'refeicaoTermino',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> refeicaoTerminoGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'refeicaoTermino',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> refeicaoTerminoLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'refeicaoTermino',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> refeicaoTerminoBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'refeicaoTermino',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> refeicaoTerminoStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'refeicaoTermino',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> refeicaoTerminoEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'refeicaoTermino',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      refeicaoTerminoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'refeicaoTermino',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      refeicaoTerminoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'refeicaoTermino',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> refeicaoTerminoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'refeicaoTermino',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> refeicaoTerminoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'refeicaoTermino',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> statusSincronizacaoEqualTo(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> statusSincronizacaoGreaterThan(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> statusSincronizacaoLessThan(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> statusSincronizacaoBetween(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> statusSincronizacaoStartsWith(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> statusSincronizacaoEndsWith(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      statusSincronizacaoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'statusSincronizacao',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      statusSincronizacaoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'statusSincronizacao',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> statusSincronizacaoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'statusSincronizacao',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> statusSincronizacaoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'statusSincronizacao',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> tempoEsperaJsonIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'tempoEsperaJson',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> tempoEsperaJsonIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'tempoEsperaJson',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> tempoEsperaJsonEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tempoEsperaJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> tempoEsperaJsonGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'tempoEsperaJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> tempoEsperaJsonLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'tempoEsperaJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> tempoEsperaJsonBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'tempoEsperaJson',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> tempoEsperaJsonStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'tempoEsperaJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> tempoEsperaJsonEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'tempoEsperaJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      tempoEsperaJsonContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'tempoEsperaJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      tempoEsperaJsonMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'tempoEsperaJson',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> tempoEsperaJsonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tempoEsperaJson',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> tempoEsperaJsonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'tempoEsperaJson',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> tipoDiaEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tipoDia',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> tipoDiaGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'tipoDia',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> tipoDiaLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'tipoDia',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> tipoDiaBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'tipoDia',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> tipoDiaStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'tipoDia',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> tipoDiaEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'tipoDia',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      tipoDiaContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'tipoDia',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      tipoDiaMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'tipoDia',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> tipoDiaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tipoDia',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> tipoDiaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'tipoDia',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> uuidEqualTo(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> uuidGreaterThan(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> uuidLessThan(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> uuidBetween(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> uuidStartsWith(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> uuidEndsWith(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      uuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      uuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'uuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> uuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> uuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> veiculoIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'veiculoId',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> veiculoIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'veiculoId',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> veiculoIdEqualTo(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> veiculoIdGreaterThan(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> veiculoIdLessThan(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> veiculoIdBetween(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> veiculoIdStartsWith(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> veiculoIdEndsWith(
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

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      veiculoIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'veiculoId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      veiculoIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'veiculoId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> veiculoIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'veiculoId',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> veiculoIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'veiculoId',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> viagemIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'viagemId',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> viagemIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'viagemId',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> viagemIdEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'viagemId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> viagemIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'viagemId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> viagemIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'viagemId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> viagemIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'viagemId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> viagemIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'viagemId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> viagemIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'viagemId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      viagemIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'viagemId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
          QAfterFilterCondition>
      viagemIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'viagemId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> viagemIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'viagemId',
        value: '',
      ));
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection,
      QAfterFilterCondition> viagemIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'viagemId',
        value: '',
      ));
    });
  }
}

extension JornadaDiariaCollectionQueryObject on QueryBuilder<
    JornadaDiariaCollection, JornadaDiariaCollection, QFilterCondition> {}

extension JornadaDiariaCollectionQueryLinks on QueryBuilder<
    JornadaDiariaCollection, JornadaDiariaCollection, QFilterCondition> {}

extension JornadaDiariaCollectionQuerySortBy
    on QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QSortBy> {
  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByCicloReferencia() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cicloReferencia', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByCicloReferenciaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cicloReferencia', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByCidadeFolga() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cidadeFolga', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByCidadeFolgaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cidadeFolga', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByDataReferencia() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dataReferencia', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByDataReferenciaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dataReferencia', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByEventosJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eventosJson', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByEventosJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eventosJson', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByFechamentoRdvId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechamentoRdvId', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByFechamentoRdvIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechamentoRdvId', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByInicioHora() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'inicioHora', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByInicioHoraDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'inicioHora', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByInicioKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'inicioKm', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByInicioKmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'inicioKm', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByInicioLocal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'inicioLocal', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByInicioLocalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'inicioLocal', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByMotivoErroValidacao() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'motivoErroValidacao', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByMotivoErroValidacaoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'motivoErroValidacao', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByObservacoes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'observacoes', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByObservacoesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'observacoes', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByOcorrenciasJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ocorrenciasJson', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByOcorrenciasJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ocorrenciasJson', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByPernoiteHora() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pernoiteHora', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByPernoiteHoraDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pernoiteHora', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByPernoiteKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pernoiteKm', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByPernoiteKmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pernoiteKm', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByPernoiteLocal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pernoiteLocal', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByPernoiteLocalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pernoiteLocal', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByRefeicaoInicio() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refeicaoInicio', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByRefeicaoInicioDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refeicaoInicio', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByRefeicaoTermino() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refeicaoTermino', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByRefeicaoTerminoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refeicaoTermino', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByStatusSincronizacao() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'statusSincronizacao', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByStatusSincronizacaoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'statusSincronizacao', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByTempoEsperaJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tempoEsperaJson', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByTempoEsperaJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tempoEsperaJson', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByTipoDia() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipoDia', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByTipoDiaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipoDia', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByVeiculoId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'veiculoId', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByVeiculoIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'veiculoId', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByViagemId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'viagemId', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      sortByViagemIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'viagemId', Sort.desc);
    });
  }
}

extension JornadaDiariaCollectionQuerySortThenBy on QueryBuilder<
    JornadaDiariaCollection, JornadaDiariaCollection, QSortThenBy> {
  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByCicloReferencia() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cicloReferencia', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByCicloReferenciaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cicloReferencia', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByCidadeFolga() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cidadeFolga', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByCidadeFolgaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cidadeFolga', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByDataReferencia() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dataReferencia', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByDataReferenciaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dataReferencia', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByEventosJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eventosJson', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByEventosJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eventosJson', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByFechamentoRdvId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechamentoRdvId', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByFechamentoRdvIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechamentoRdvId', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByInicioHora() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'inicioHora', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByInicioHoraDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'inicioHora', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByInicioKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'inicioKm', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByInicioKmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'inicioKm', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByInicioLocal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'inicioLocal', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByInicioLocalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'inicioLocal', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByMotivoErroValidacao() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'motivoErroValidacao', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByMotivoErroValidacaoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'motivoErroValidacao', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByObservacoes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'observacoes', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByObservacoesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'observacoes', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByOcorrenciasJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ocorrenciasJson', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByOcorrenciasJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ocorrenciasJson', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByPernoiteHora() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pernoiteHora', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByPernoiteHoraDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pernoiteHora', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByPernoiteKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pernoiteKm', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByPernoiteKmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pernoiteKm', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByPernoiteLocal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pernoiteLocal', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByPernoiteLocalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pernoiteLocal', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByRefeicaoInicio() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refeicaoInicio', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByRefeicaoInicioDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refeicaoInicio', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByRefeicaoTermino() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refeicaoTermino', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByRefeicaoTerminoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'refeicaoTermino', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByStatusSincronizacao() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'statusSincronizacao', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByStatusSincronizacaoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'statusSincronizacao', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByTempoEsperaJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tempoEsperaJson', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByTempoEsperaJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tempoEsperaJson', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByTipoDia() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipoDia', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByTipoDiaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipoDia', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByVeiculoId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'veiculoId', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByVeiculoIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'veiculoId', Sort.desc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByViagemId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'viagemId', Sort.asc);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QAfterSortBy>
      thenByViagemIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'viagemId', Sort.desc);
    });
  }
}

extension JornadaDiariaCollectionQueryWhereDistinct on QueryBuilder<
    JornadaDiariaCollection, JornadaDiariaCollection, QDistinct> {
  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QDistinct>
      distinctByCicloReferencia({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cicloReferencia',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QDistinct>
      distinctByCidadeFolga({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cidadeFolga', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QDistinct>
      distinctByDataReferencia({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'dataReferencia',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QDistinct>
      distinctByEventosJson({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'eventosJson', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QDistinct>
      distinctByFechamentoRdvId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechamentoRdvId',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QDistinct>
      distinctByInicioHora({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'inicioHora', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QDistinct>
      distinctByInicioKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'inicioKm');
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QDistinct>
      distinctByInicioLocal({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'inicioLocal', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QDistinct>
      distinctByMotivoErroValidacao({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'motivoErroValidacao',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QDistinct>
      distinctByObservacoes({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'observacoes', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QDistinct>
      distinctByOcorrenciasJson({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ocorrenciasJson',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QDistinct>
      distinctByPernoiteHora({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'pernoiteHora', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QDistinct>
      distinctByPernoiteKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'pernoiteKm');
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QDistinct>
      distinctByPernoiteLocal({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'pernoiteLocal',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QDistinct>
      distinctByRefeicaoInicio({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'refeicaoInicio',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QDistinct>
      distinctByRefeicaoTermino({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'refeicaoTermino',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QDistinct>
      distinctByStatusSincronizacao({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'statusSincronizacao',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QDistinct>
      distinctByTempoEsperaJson({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tempoEsperaJson',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QDistinct>
      distinctByTipoDia({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tipoDia', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QDistinct>
      distinctByUuid({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'uuid', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QDistinct>
      distinctByVeiculoId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'veiculoId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JornadaDiariaCollection, JornadaDiariaCollection, QDistinct>
      distinctByViagemId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'viagemId', caseSensitive: caseSensitive);
    });
  }
}

extension JornadaDiariaCollectionQueryProperty on QueryBuilder<
    JornadaDiariaCollection, JornadaDiariaCollection, QQueryProperty> {
  QueryBuilder<JornadaDiariaCollection, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<JornadaDiariaCollection, String, QQueryOperations>
      cicloReferenciaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cicloReferencia');
    });
  }

  QueryBuilder<JornadaDiariaCollection, String?, QQueryOperations>
      cidadeFolgaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cidadeFolga');
    });
  }

  QueryBuilder<JornadaDiariaCollection, String, QQueryOperations>
      dataReferenciaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'dataReferencia');
    });
  }

  QueryBuilder<JornadaDiariaCollection, String?, QQueryOperations>
      eventosJsonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'eventosJson');
    });
  }

  QueryBuilder<JornadaDiariaCollection, String?, QQueryOperations>
      fechamentoRdvIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechamentoRdvId');
    });
  }

  QueryBuilder<JornadaDiariaCollection, String?, QQueryOperations>
      inicioHoraProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'inicioHora');
    });
  }

  QueryBuilder<JornadaDiariaCollection, double?, QQueryOperations>
      inicioKmProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'inicioKm');
    });
  }

  QueryBuilder<JornadaDiariaCollection, String?, QQueryOperations>
      inicioLocalProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'inicioLocal');
    });
  }

  QueryBuilder<JornadaDiariaCollection, String?, QQueryOperations>
      motivoErroValidacaoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'motivoErroValidacao');
    });
  }

  QueryBuilder<JornadaDiariaCollection, String?, QQueryOperations>
      observacoesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'observacoes');
    });
  }

  QueryBuilder<JornadaDiariaCollection, String?, QQueryOperations>
      ocorrenciasJsonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ocorrenciasJson');
    });
  }

  QueryBuilder<JornadaDiariaCollection, String?, QQueryOperations>
      pernoiteHoraProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'pernoiteHora');
    });
  }

  QueryBuilder<JornadaDiariaCollection, double?, QQueryOperations>
      pernoiteKmProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'pernoiteKm');
    });
  }

  QueryBuilder<JornadaDiariaCollection, String?, QQueryOperations>
      pernoiteLocalProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'pernoiteLocal');
    });
  }

  QueryBuilder<JornadaDiariaCollection, String?, QQueryOperations>
      refeicaoInicioProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'refeicaoInicio');
    });
  }

  QueryBuilder<JornadaDiariaCollection, String?, QQueryOperations>
      refeicaoTerminoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'refeicaoTermino');
    });
  }

  QueryBuilder<JornadaDiariaCollection, String, QQueryOperations>
      statusSincronizacaoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'statusSincronizacao');
    });
  }

  QueryBuilder<JornadaDiariaCollection, String?, QQueryOperations>
      tempoEsperaJsonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tempoEsperaJson');
    });
  }

  QueryBuilder<JornadaDiariaCollection, String, QQueryOperations>
      tipoDiaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tipoDia');
    });
  }

  QueryBuilder<JornadaDiariaCollection, String, QQueryOperations>
      uuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'uuid');
    });
  }

  QueryBuilder<JornadaDiariaCollection, String?, QQueryOperations>
      veiculoIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'veiculoId');
    });
  }

  QueryBuilder<JornadaDiariaCollection, String?, QQueryOperations>
      viagemIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'viagemId');
    });
  }
}
