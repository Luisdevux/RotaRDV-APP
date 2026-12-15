// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rota_meta_collection.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetRotaMetaCollectionCollection on Isar {
  IsarCollection<RotaMetaCollection> get rotaMetaCollections =>
      this.collection();
}

const RotaMetaCollectionSchema = CollectionSchema(
  name: r'RotaMetaCollection',
  id: 4979057371797378931,
  properties: {
    r'destinoCidade': PropertySchema(
      id: 0,
      name: r'destinoCidade',
      type: IsarType.string,
    ),
    r'destinoEstado': PropertySchema(
      id: 1,
      name: r'destinoEstado',
      type: IsarType.string,
    ),
    r'destinoLocal': PropertySchema(
      id: 2,
      name: r'destinoLocal',
      type: IsarType.string,
    ),
    r'kmPadrao': PropertySchema(
      id: 3,
      name: r'kmPadrao',
      type: IsarType.double,
    ),
    r'metasPorEixoJson': PropertySchema(
      id: 4,
      name: r'metasPorEixoJson',
      type: IsarType.string,
    ),
    r'origemCidade': PropertySchema(
      id: 5,
      name: r'origemCidade',
      type: IsarType.string,
    ),
    r'origemEstado': PropertySchema(
      id: 6,
      name: r'origemEstado',
      type: IsarType.string,
    ),
    r'origemLocal': PropertySchema(
      id: 7,
      name: r'origemLocal',
      type: IsarType.string,
    ),
    r'regimeCarga': PropertySchema(
      id: 8,
      name: r'regimeCarga',
      type: IsarType.string,
    ),
    r'remoteId': PropertySchema(
      id: 9,
      name: r'remoteId',
      type: IsarType.string,
    ),
    r'tituloResumo': PropertySchema(
      id: 10,
      name: r'tituloResumo',
      type: IsarType.string,
    ),
    r'unidadeProdutora': PropertySchema(
      id: 11,
      name: r'unidadeProdutora',
      type: IsarType.string,
    ),
    r'versaoTabela': PropertySchema(
      id: 12,
      name: r'versaoTabela',
      type: IsarType.string,
    )
  },
  estimateSize: _rotaMetaCollectionEstimateSize,
  serialize: _rotaMetaCollectionSerialize,
  deserialize: _rotaMetaCollectionDeserialize,
  deserializeProp: _rotaMetaCollectionDeserializeProp,
  idName: r'id',
  indexes: {
    r'remoteId': IndexSchema(
      id: 6301175856541681032,
      name: r'remoteId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'remoteId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _rotaMetaCollectionGetId,
  getLinks: _rotaMetaCollectionGetLinks,
  attach: _rotaMetaCollectionAttach,
  version: '3.1.0+1',
);

int _rotaMetaCollectionEstimateSize(
  RotaMetaCollection object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.destinoCidade.length * 3;
  {
    final value = object.destinoEstado;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.destinoLocal;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.metasPorEixoJson;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.origemCidade.length * 3;
  {
    final value = object.origemEstado;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.origemLocal;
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
  bytesCount += 3 + object.remoteId.length * 3;
  bytesCount += 3 + object.tituloResumo.length * 3;
  {
    final value = object.unidadeProdutora;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.versaoTabela;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _rotaMetaCollectionSerialize(
  RotaMetaCollection object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.destinoCidade);
  writer.writeString(offsets[1], object.destinoEstado);
  writer.writeString(offsets[2], object.destinoLocal);
  writer.writeDouble(offsets[3], object.kmPadrao);
  writer.writeString(offsets[4], object.metasPorEixoJson);
  writer.writeString(offsets[5], object.origemCidade);
  writer.writeString(offsets[6], object.origemEstado);
  writer.writeString(offsets[7], object.origemLocal);
  writer.writeString(offsets[8], object.regimeCarga);
  writer.writeString(offsets[9], object.remoteId);
  writer.writeString(offsets[10], object.tituloResumo);
  writer.writeString(offsets[11], object.unidadeProdutora);
  writer.writeString(offsets[12], object.versaoTabela);
}

RotaMetaCollection _rotaMetaCollectionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = RotaMetaCollection();
  object.destinoCidade = reader.readString(offsets[0]);
  object.destinoEstado = reader.readStringOrNull(offsets[1]);
  object.destinoLocal = reader.readStringOrNull(offsets[2]);
  object.id = id;
  object.kmPadrao = reader.readDoubleOrNull(offsets[3]);
  object.metasPorEixoJson = reader.readStringOrNull(offsets[4]);
  object.origemCidade = reader.readString(offsets[5]);
  object.origemEstado = reader.readStringOrNull(offsets[6]);
  object.origemLocal = reader.readStringOrNull(offsets[7]);
  object.regimeCarga = reader.readStringOrNull(offsets[8]);
  object.remoteId = reader.readString(offsets[9]);
  object.unidadeProdutora = reader.readStringOrNull(offsets[11]);
  object.versaoTabela = reader.readStringOrNull(offsets[12]);
  return object;
}

P _rotaMetaCollectionDeserializeProp<P>(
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
      return (reader.readStringOrNull(offset)) as P;
    case 3:
      return (reader.readDoubleOrNull(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readStringOrNull(offset)) as P;
    case 7:
      return (reader.readStringOrNull(offset)) as P;
    case 8:
      return (reader.readStringOrNull(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    case 10:
      return (reader.readString(offset)) as P;
    case 11:
      return (reader.readStringOrNull(offset)) as P;
    case 12:
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _rotaMetaCollectionGetId(RotaMetaCollection object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _rotaMetaCollectionGetLinks(
    RotaMetaCollection object) {
  return [];
}

void _rotaMetaCollectionAttach(
    IsarCollection<dynamic> col, Id id, RotaMetaCollection object) {
  object.id = id;
}

extension RotaMetaCollectionByIndex on IsarCollection<RotaMetaCollection> {
  Future<RotaMetaCollection?> getByRemoteId(String remoteId) {
    return getByIndex(r'remoteId', [remoteId]);
  }

  RotaMetaCollection? getByRemoteIdSync(String remoteId) {
    return getByIndexSync(r'remoteId', [remoteId]);
  }

  Future<bool> deleteByRemoteId(String remoteId) {
    return deleteByIndex(r'remoteId', [remoteId]);
  }

  bool deleteByRemoteIdSync(String remoteId) {
    return deleteByIndexSync(r'remoteId', [remoteId]);
  }

  Future<List<RotaMetaCollection?>> getAllByRemoteId(
      List<String> remoteIdValues) {
    final values = remoteIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'remoteId', values);
  }

  List<RotaMetaCollection?> getAllByRemoteIdSync(List<String> remoteIdValues) {
    final values = remoteIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'remoteId', values);
  }

  Future<int> deleteAllByRemoteId(List<String> remoteIdValues) {
    final values = remoteIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'remoteId', values);
  }

  int deleteAllByRemoteIdSync(List<String> remoteIdValues) {
    final values = remoteIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'remoteId', values);
  }

  Future<Id> putByRemoteId(RotaMetaCollection object) {
    return putByIndex(r'remoteId', object);
  }

  Id putByRemoteIdSync(RotaMetaCollection object, {bool saveLinks = true}) {
    return putByIndexSync(r'remoteId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByRemoteId(List<RotaMetaCollection> objects) {
    return putAllByIndex(r'remoteId', objects);
  }

  List<Id> putAllByRemoteIdSync(List<RotaMetaCollection> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'remoteId', objects, saveLinks: saveLinks);
  }
}

extension RotaMetaCollectionQueryWhereSort
    on QueryBuilder<RotaMetaCollection, RotaMetaCollection, QWhere> {
  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension RotaMetaCollectionQueryWhere
    on QueryBuilder<RotaMetaCollection, RotaMetaCollection, QWhereClause> {
  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterWhereClause>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterWhereClause>
      idBetween(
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterWhereClause>
      remoteIdEqualTo(String remoteId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'remoteId',
        value: [remoteId],
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterWhereClause>
      remoteIdNotEqualTo(String remoteId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'remoteId',
              lower: [],
              upper: [remoteId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'remoteId',
              lower: [remoteId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'remoteId',
              lower: [remoteId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'remoteId',
              lower: [],
              upper: [remoteId],
              includeUpper: false,
            ));
      }
    });
  }
}

extension RotaMetaCollectionQueryFilter
    on QueryBuilder<RotaMetaCollection, RotaMetaCollection, QFilterCondition> {
  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoCidadeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'destinoCidade',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoCidadeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'destinoCidade',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoCidadeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'destinoCidade',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoCidadeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'destinoCidade',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoEstadoIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'destinoEstado',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoEstadoIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'destinoEstado',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoEstadoEqualTo(
    String? value, {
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoEstadoGreaterThan(
    String? value, {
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoEstadoLessThan(
    String? value, {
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoEstadoBetween(
    String? lower,
    String? upper, {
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoEstadoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'destinoEstado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoEstadoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'destinoEstado',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoEstadoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'destinoEstado',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoEstadoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'destinoEstado',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoLocalIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'destinoLocal',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoLocalIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'destinoLocal',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoLocalEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'destinoLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoLocalGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'destinoLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoLocalLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'destinoLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoLocalBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'destinoLocal',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoLocalStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'destinoLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoLocalEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'destinoLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoLocalContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'destinoLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoLocalMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'destinoLocal',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoLocalIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'destinoLocal',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      destinoLocalIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'destinoLocal',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      kmPadraoIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'kmPadrao',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      kmPadraoIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'kmPadrao',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      kmPadraoEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'kmPadrao',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      kmPadraoGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'kmPadrao',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      kmPadraoLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'kmPadrao',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      kmPadraoBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'kmPadrao',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      metasPorEixoJsonIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'metasPorEixoJson',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      metasPorEixoJsonIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'metasPorEixoJson',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      metasPorEixoJsonEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'metasPorEixoJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      metasPorEixoJsonGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'metasPorEixoJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      metasPorEixoJsonLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'metasPorEixoJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      metasPorEixoJsonBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'metasPorEixoJson',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      metasPorEixoJsonStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'metasPorEixoJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      metasPorEixoJsonEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'metasPorEixoJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      metasPorEixoJsonContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'metasPorEixoJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      metasPorEixoJsonMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'metasPorEixoJson',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      metasPorEixoJsonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'metasPorEixoJson',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      metasPorEixoJsonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'metasPorEixoJson',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemCidadeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'origemCidade',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemCidadeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'origemCidade',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemCidadeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'origemCidade',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemCidadeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'origemCidade',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemEstadoIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'origemEstado',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemEstadoIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'origemEstado',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemEstadoEqualTo(
    String? value, {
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemEstadoGreaterThan(
    String? value, {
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemEstadoLessThan(
    String? value, {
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemEstadoBetween(
    String? lower,
    String? upper, {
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemEstadoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'origemEstado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemEstadoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'origemEstado',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemEstadoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'origemEstado',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemEstadoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'origemEstado',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemLocalIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'origemLocal',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemLocalIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'origemLocal',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemLocalEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'origemLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemLocalGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'origemLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemLocalLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'origemLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemLocalBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'origemLocal',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemLocalStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'origemLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemLocalEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'origemLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemLocalContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'origemLocal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemLocalMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'origemLocal',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemLocalIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'origemLocal',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      origemLocalIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'origemLocal',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      regimeCargaIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'regimeCarga',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      regimeCargaIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'regimeCarga',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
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

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      regimeCargaContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'regimeCarga',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      regimeCargaMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'regimeCarga',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      regimeCargaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'regimeCarga',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      regimeCargaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'regimeCarga',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      remoteIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'remoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      remoteIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'remoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      remoteIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'remoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      remoteIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'remoteId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      remoteIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'remoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      remoteIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'remoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      remoteIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'remoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      remoteIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'remoteId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      remoteIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'remoteId',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      remoteIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'remoteId',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      tituloResumoEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tituloResumo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      tituloResumoGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'tituloResumo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      tituloResumoLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'tituloResumo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      tituloResumoBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'tituloResumo',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      tituloResumoStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'tituloResumo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      tituloResumoEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'tituloResumo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      tituloResumoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'tituloResumo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      tituloResumoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'tituloResumo',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      tituloResumoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tituloResumo',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      tituloResumoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'tituloResumo',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      unidadeProdutoraIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'unidadeProdutora',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      unidadeProdutoraIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'unidadeProdutora',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      unidadeProdutoraEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'unidadeProdutora',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      unidadeProdutoraGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'unidadeProdutora',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      unidadeProdutoraLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'unidadeProdutora',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      unidadeProdutoraBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'unidadeProdutora',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      unidadeProdutoraStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'unidadeProdutora',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      unidadeProdutoraEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'unidadeProdutora',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      unidadeProdutoraContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'unidadeProdutora',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      unidadeProdutoraMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'unidadeProdutora',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      unidadeProdutoraIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'unidadeProdutora',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      unidadeProdutoraIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'unidadeProdutora',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      versaoTabelaIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'versaoTabela',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      versaoTabelaIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'versaoTabela',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      versaoTabelaEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'versaoTabela',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      versaoTabelaGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'versaoTabela',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      versaoTabelaLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'versaoTabela',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      versaoTabelaBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'versaoTabela',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      versaoTabelaStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'versaoTabela',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      versaoTabelaEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'versaoTabela',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      versaoTabelaContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'versaoTabela',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      versaoTabelaMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'versaoTabela',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      versaoTabelaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'versaoTabela',
        value: '',
      ));
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterFilterCondition>
      versaoTabelaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'versaoTabela',
        value: '',
      ));
    });
  }
}

extension RotaMetaCollectionQueryObject
    on QueryBuilder<RotaMetaCollection, RotaMetaCollection, QFilterCondition> {}

extension RotaMetaCollectionQueryLinks
    on QueryBuilder<RotaMetaCollection, RotaMetaCollection, QFilterCondition> {}

extension RotaMetaCollectionQuerySortBy
    on QueryBuilder<RotaMetaCollection, RotaMetaCollection, QSortBy> {
  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByDestinoCidade() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoCidade', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByDestinoCidadeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoCidade', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByDestinoEstado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoEstado', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByDestinoEstadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoEstado', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByDestinoLocal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoLocal', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByDestinoLocalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoLocal', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByKmPadrao() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kmPadrao', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByKmPadraoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kmPadrao', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByMetasPorEixoJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'metasPorEixoJson', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByMetasPorEixoJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'metasPorEixoJson', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByOrigemCidade() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemCidade', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByOrigemCidadeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemCidade', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByOrigemEstado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemEstado', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByOrigemEstadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemEstado', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByOrigemLocal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemLocal', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByOrigemLocalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemLocal', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByRegimeCarga() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'regimeCarga', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByRegimeCargaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'regimeCarga', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByRemoteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByRemoteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByTituloResumo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tituloResumo', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByTituloResumoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tituloResumo', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByUnidadeProdutora() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unidadeProdutora', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByUnidadeProdutoraDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unidadeProdutora', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByVersaoTabela() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'versaoTabela', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      sortByVersaoTabelaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'versaoTabela', Sort.desc);
    });
  }
}

extension RotaMetaCollectionQuerySortThenBy
    on QueryBuilder<RotaMetaCollection, RotaMetaCollection, QSortThenBy> {
  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByDestinoCidade() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoCidade', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByDestinoCidadeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoCidade', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByDestinoEstado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoEstado', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByDestinoEstadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoEstado', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByDestinoLocal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoLocal', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByDestinoLocalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destinoLocal', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByKmPadrao() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kmPadrao', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByKmPadraoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kmPadrao', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByMetasPorEixoJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'metasPorEixoJson', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByMetasPorEixoJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'metasPorEixoJson', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByOrigemCidade() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemCidade', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByOrigemCidadeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemCidade', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByOrigemEstado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemEstado', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByOrigemEstadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemEstado', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByOrigemLocal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemLocal', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByOrigemLocalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'origemLocal', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByRegimeCarga() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'regimeCarga', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByRegimeCargaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'regimeCarga', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByRemoteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByRemoteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByTituloResumo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tituloResumo', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByTituloResumoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tituloResumo', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByUnidadeProdutora() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unidadeProdutora', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByUnidadeProdutoraDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'unidadeProdutora', Sort.desc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByVersaoTabela() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'versaoTabela', Sort.asc);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QAfterSortBy>
      thenByVersaoTabelaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'versaoTabela', Sort.desc);
    });
  }
}

extension RotaMetaCollectionQueryWhereDistinct
    on QueryBuilder<RotaMetaCollection, RotaMetaCollection, QDistinct> {
  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QDistinct>
      distinctByDestinoCidade({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'destinoCidade',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QDistinct>
      distinctByDestinoEstado({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'destinoEstado',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QDistinct>
      distinctByDestinoLocal({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'destinoLocal', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QDistinct>
      distinctByKmPadrao() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'kmPadrao');
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QDistinct>
      distinctByMetasPorEixoJson({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'metasPorEixoJson',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QDistinct>
      distinctByOrigemCidade({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'origemCidade', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QDistinct>
      distinctByOrigemEstado({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'origemEstado', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QDistinct>
      distinctByOrigemLocal({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'origemLocal', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QDistinct>
      distinctByRegimeCarga({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'regimeCarga', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QDistinct>
      distinctByRemoteId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'remoteId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QDistinct>
      distinctByTituloResumo({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tituloResumo', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QDistinct>
      distinctByUnidadeProdutora({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'unidadeProdutora',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RotaMetaCollection, RotaMetaCollection, QDistinct>
      distinctByVersaoTabela({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'versaoTabela', caseSensitive: caseSensitive);
    });
  }
}

extension RotaMetaCollectionQueryProperty
    on QueryBuilder<RotaMetaCollection, RotaMetaCollection, QQueryProperty> {
  QueryBuilder<RotaMetaCollection, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<RotaMetaCollection, String, QQueryOperations>
      destinoCidadeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'destinoCidade');
    });
  }

  QueryBuilder<RotaMetaCollection, String?, QQueryOperations>
      destinoEstadoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'destinoEstado');
    });
  }

  QueryBuilder<RotaMetaCollection, String?, QQueryOperations>
      destinoLocalProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'destinoLocal');
    });
  }

  QueryBuilder<RotaMetaCollection, double?, QQueryOperations>
      kmPadraoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'kmPadrao');
    });
  }

  QueryBuilder<RotaMetaCollection, String?, QQueryOperations>
      metasPorEixoJsonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'metasPorEixoJson');
    });
  }

  QueryBuilder<RotaMetaCollection, String, QQueryOperations>
      origemCidadeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'origemCidade');
    });
  }

  QueryBuilder<RotaMetaCollection, String?, QQueryOperations>
      origemEstadoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'origemEstado');
    });
  }

  QueryBuilder<RotaMetaCollection, String?, QQueryOperations>
      origemLocalProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'origemLocal');
    });
  }

  QueryBuilder<RotaMetaCollection, String?, QQueryOperations>
      regimeCargaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'regimeCarga');
    });
  }

  QueryBuilder<RotaMetaCollection, String, QQueryOperations>
      remoteIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'remoteId');
    });
  }

  QueryBuilder<RotaMetaCollection, String, QQueryOperations>
      tituloResumoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tituloResumo');
    });
  }

  QueryBuilder<RotaMetaCollection, String?, QQueryOperations>
      unidadeProdutoraProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'unidadeProdutora');
    });
  }

  QueryBuilder<RotaMetaCollection, String?, QQueryOperations>
      versaoTabelaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'versaoTabela');
    });
  }
}
