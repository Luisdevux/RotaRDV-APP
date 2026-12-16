// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ponto_gps_collection.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetPontoGpsCollectionCollection on Isar {
  IsarCollection<PontoGpsCollection> get pontoGpsCollections =>
      this.collection();
}

const PontoGpsCollectionSchema = CollectionSchema(
  name: r'PontoGpsCollection',
  id: 5664402704950114628,
  properties: {
    r'altitude': PropertySchema(
      id: 0,
      name: r'altitude',
      type: IsarType.double,
    ),
    r'capturadoEm': PropertySchema(
      id: 1,
      name: r'capturadoEm',
      type: IsarType.dateTime,
    ),
    r'heading': PropertySchema(
      id: 2,
      name: r'heading',
      type: IsarType.double,
    ),
    r'latitude': PropertySchema(
      id: 3,
      name: r'latitude',
      type: IsarType.double,
    ),
    r'longitude': PropertySchema(
      id: 4,
      name: r'longitude',
      type: IsarType.double,
    ),
    r'precisao': PropertySchema(
      id: 5,
      name: r'precisao',
      type: IsarType.double,
    ),
    r'statusSincronizacao': PropertySchema(
      id: 6,
      name: r'statusSincronizacao',
      type: IsarType.string,
    ),
    r'uuid': PropertySchema(
      id: 7,
      name: r'uuid',
      type: IsarType.string,
    ),
    r'velocidadeKmh': PropertySchema(
      id: 8,
      name: r'velocidadeKmh',
      type: IsarType.double,
    ),
    r'viagemId': PropertySchema(
      id: 9,
      name: r'viagemId',
      type: IsarType.string,
    )
  },
  estimateSize: _pontoGpsCollectionEstimateSize,
  serialize: _pontoGpsCollectionSerialize,
  deserialize: _pontoGpsCollectionDeserialize,
  deserializeProp: _pontoGpsCollectionDeserializeProp,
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
    r'viagemId': IndexSchema(
      id: 2982983543883363683,
      name: r'viagemId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'viagemId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'capturadoEm': IndexSchema(
      id: 907654245476406146,
      name: r'capturadoEm',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'capturadoEm',
          type: IndexType.value,
          caseSensitive: false,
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
  getId: _pontoGpsCollectionGetId,
  getLinks: _pontoGpsCollectionGetLinks,
  attach: _pontoGpsCollectionAttach,
  version: '3.1.0+1',
);

int _pontoGpsCollectionEstimateSize(
  PontoGpsCollection object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.statusSincronizacao.length * 3;
  bytesCount += 3 + object.uuid.length * 3;
  bytesCount += 3 + object.viagemId.length * 3;
  return bytesCount;
}

void _pontoGpsCollectionSerialize(
  PontoGpsCollection object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.altitude);
  writer.writeDateTime(offsets[1], object.capturadoEm);
  writer.writeDouble(offsets[2], object.heading);
  writer.writeDouble(offsets[3], object.latitude);
  writer.writeDouble(offsets[4], object.longitude);
  writer.writeDouble(offsets[5], object.precisao);
  writer.writeString(offsets[6], object.statusSincronizacao);
  writer.writeString(offsets[7], object.uuid);
  writer.writeDouble(offsets[8], object.velocidadeKmh);
  writer.writeString(offsets[9], object.viagemId);
}

PontoGpsCollection _pontoGpsCollectionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PontoGpsCollection();
  object.altitude = reader.readDoubleOrNull(offsets[0]);
  object.capturadoEm = reader.readDateTime(offsets[1]);
  object.heading = reader.readDoubleOrNull(offsets[2]);
  object.id = id;
  object.latitude = reader.readDouble(offsets[3]);
  object.longitude = reader.readDouble(offsets[4]);
  object.precisao = reader.readDoubleOrNull(offsets[5]);
  object.statusSincronizacao = reader.readString(offsets[6]);
  object.uuid = reader.readString(offsets[7]);
  object.velocidadeKmh = reader.readDoubleOrNull(offsets[8]);
  object.viagemId = reader.readString(offsets[9]);
  return object;
}

P _pontoGpsCollectionDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDoubleOrNull(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readDoubleOrNull(offset)) as P;
    case 3:
      return (reader.readDouble(offset)) as P;
    case 4:
      return (reader.readDouble(offset)) as P;
    case 5:
      return (reader.readDoubleOrNull(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readDoubleOrNull(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _pontoGpsCollectionGetId(PontoGpsCollection object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _pontoGpsCollectionGetLinks(
    PontoGpsCollection object) {
  return [];
}

void _pontoGpsCollectionAttach(
    IsarCollection<dynamic> col, Id id, PontoGpsCollection object) {
  object.id = id;
}

extension PontoGpsCollectionByIndex on IsarCollection<PontoGpsCollection> {
  Future<PontoGpsCollection?> getByUuid(String uuid) {
    return getByIndex(r'uuid', [uuid]);
  }

  PontoGpsCollection? getByUuidSync(String uuid) {
    return getByIndexSync(r'uuid', [uuid]);
  }

  Future<bool> deleteByUuid(String uuid) {
    return deleteByIndex(r'uuid', [uuid]);
  }

  bool deleteByUuidSync(String uuid) {
    return deleteByIndexSync(r'uuid', [uuid]);
  }

  Future<List<PontoGpsCollection?>> getAllByUuid(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return getAllByIndex(r'uuid', values);
  }

  List<PontoGpsCollection?> getAllByUuidSync(List<String> uuidValues) {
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

  Future<Id> putByUuid(PontoGpsCollection object) {
    return putByIndex(r'uuid', object);
  }

  Id putByUuidSync(PontoGpsCollection object, {bool saveLinks = true}) {
    return putByIndexSync(r'uuid', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByUuid(List<PontoGpsCollection> objects) {
    return putAllByIndex(r'uuid', objects);
  }

  List<Id> putAllByUuidSync(List<PontoGpsCollection> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'uuid', objects, saveLinks: saveLinks);
  }
}

extension PontoGpsCollectionQueryWhereSort
    on QueryBuilder<PontoGpsCollection, PontoGpsCollection, QWhere> {
  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterWhere>
      anyCapturadoEm() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'capturadoEm'),
      );
    });
  }
}

extension PontoGpsCollectionQueryWhere
    on QueryBuilder<PontoGpsCollection, PontoGpsCollection, QWhereClause> {
  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterWhereClause>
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterWhereClause>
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterWhereClause>
      uuidEqualTo(String uuid) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'uuid',
        value: [uuid],
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterWhereClause>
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterWhereClause>
      viagemIdEqualTo(String viagemId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'viagemId',
        value: [viagemId],
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterWhereClause>
      viagemIdNotEqualTo(String viagemId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'viagemId',
              lower: [],
              upper: [viagemId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'viagemId',
              lower: [viagemId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'viagemId',
              lower: [viagemId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'viagemId',
              lower: [],
              upper: [viagemId],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterWhereClause>
      capturadoEmEqualTo(DateTime capturadoEm) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'capturadoEm',
        value: [capturadoEm],
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterWhereClause>
      capturadoEmNotEqualTo(DateTime capturadoEm) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'capturadoEm',
              lower: [],
              upper: [capturadoEm],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'capturadoEm',
              lower: [capturadoEm],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'capturadoEm',
              lower: [capturadoEm],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'capturadoEm',
              lower: [],
              upper: [capturadoEm],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterWhereClause>
      capturadoEmGreaterThan(
    DateTime capturadoEm, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'capturadoEm',
        lower: [capturadoEm],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterWhereClause>
      capturadoEmLessThan(
    DateTime capturadoEm, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'capturadoEm',
        lower: [],
        upper: [capturadoEm],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterWhereClause>
      capturadoEmBetween(
    DateTime lowerCapturadoEm,
    DateTime upperCapturadoEm, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'capturadoEm',
        lower: [lowerCapturadoEm],
        includeLower: includeLower,
        upper: [upperCapturadoEm],
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterWhereClause>
      statusSincronizacaoEqualTo(String statusSincronizacao) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'statusSincronizacao',
        value: [statusSincronizacao],
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterWhereClause>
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

extension PontoGpsCollectionQueryFilter
    on QueryBuilder<PontoGpsCollection, PontoGpsCollection, QFilterCondition> {
  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      altitudeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'altitude',
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      altitudeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'altitude',
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      altitudeEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'altitude',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      altitudeGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'altitude',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      altitudeLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'altitude',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      altitudeBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'altitude',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      capturadoEmEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'capturadoEm',
        value: value,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      capturadoEmGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'capturadoEm',
        value: value,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      capturadoEmLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'capturadoEm',
        value: value,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      capturadoEmBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'capturadoEm',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      headingIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'heading',
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      headingIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'heading',
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      headingEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'heading',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      headingGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'heading',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      headingLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'heading',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      headingBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'heading',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      latitudeEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'latitude',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      latitudeGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'latitude',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      latitudeLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'latitude',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      latitudeBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'latitude',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      longitudeEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'longitude',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      longitudeGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'longitude',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      longitudeLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'longitude',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      longitudeBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'longitude',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      precisaoIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'precisao',
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      precisaoIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'precisao',
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      precisaoEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'precisao',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      precisaoGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'precisao',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      precisaoLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'precisao',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      precisaoBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'precisao',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      statusSincronizacaoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'statusSincronizacao',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      statusSincronizacaoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'statusSincronizacao',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      statusSincronizacaoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'statusSincronizacao',
        value: '',
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      statusSincronizacaoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'statusSincronizacao',
        value: '',
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      uuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      uuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'uuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      uuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      uuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      velocidadeKmhIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'velocidadeKmh',
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      velocidadeKmhIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'velocidadeKmh',
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      velocidadeKmhEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'velocidadeKmh',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      velocidadeKmhGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'velocidadeKmh',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      velocidadeKmhLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'velocidadeKmh',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      velocidadeKmhBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'velocidadeKmh',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      viagemIdEqualTo(
    String value, {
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      viagemIdGreaterThan(
    String value, {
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      viagemIdLessThan(
    String value, {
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      viagemIdBetween(
    String lower,
    String upper, {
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      viagemIdStartsWith(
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      viagemIdEndsWith(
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

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      viagemIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'viagemId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      viagemIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'viagemId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      viagemIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'viagemId',
        value: '',
      ));
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterFilterCondition>
      viagemIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'viagemId',
        value: '',
      ));
    });
  }
}

extension PontoGpsCollectionQueryObject
    on QueryBuilder<PontoGpsCollection, PontoGpsCollection, QFilterCondition> {}

extension PontoGpsCollectionQueryLinks
    on QueryBuilder<PontoGpsCollection, PontoGpsCollection, QFilterCondition> {}

extension PontoGpsCollectionQuerySortBy
    on QueryBuilder<PontoGpsCollection, PontoGpsCollection, QSortBy> {
  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      sortByAltitude() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'altitude', Sort.asc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      sortByAltitudeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'altitude', Sort.desc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      sortByCapturadoEm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'capturadoEm', Sort.asc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      sortByCapturadoEmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'capturadoEm', Sort.desc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      sortByHeading() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'heading', Sort.asc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      sortByHeadingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'heading', Sort.desc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      sortByLatitude() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'latitude', Sort.asc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      sortByLatitudeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'latitude', Sort.desc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      sortByLongitude() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longitude', Sort.asc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      sortByLongitudeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longitude', Sort.desc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      sortByPrecisao() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'precisao', Sort.asc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      sortByPrecisaoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'precisao', Sort.desc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      sortByStatusSincronizacao() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'statusSincronizacao', Sort.asc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      sortByStatusSincronizacaoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'statusSincronizacao', Sort.desc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      sortByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      sortByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      sortByVelocidadeKmh() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'velocidadeKmh', Sort.asc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      sortByVelocidadeKmhDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'velocidadeKmh', Sort.desc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      sortByViagemId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'viagemId', Sort.asc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      sortByViagemIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'viagemId', Sort.desc);
    });
  }
}

extension PontoGpsCollectionQuerySortThenBy
    on QueryBuilder<PontoGpsCollection, PontoGpsCollection, QSortThenBy> {
  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      thenByAltitude() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'altitude', Sort.asc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      thenByAltitudeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'altitude', Sort.desc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      thenByCapturadoEm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'capturadoEm', Sort.asc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      thenByCapturadoEmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'capturadoEm', Sort.desc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      thenByHeading() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'heading', Sort.asc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      thenByHeadingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'heading', Sort.desc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      thenByLatitude() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'latitude', Sort.asc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      thenByLatitudeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'latitude', Sort.desc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      thenByLongitude() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longitude', Sort.asc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      thenByLongitudeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longitude', Sort.desc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      thenByPrecisao() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'precisao', Sort.asc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      thenByPrecisaoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'precisao', Sort.desc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      thenByStatusSincronizacao() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'statusSincronizacao', Sort.asc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      thenByStatusSincronizacaoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'statusSincronizacao', Sort.desc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      thenByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      thenByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      thenByVelocidadeKmh() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'velocidadeKmh', Sort.asc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      thenByVelocidadeKmhDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'velocidadeKmh', Sort.desc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      thenByViagemId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'viagemId', Sort.asc);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QAfterSortBy>
      thenByViagemIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'viagemId', Sort.desc);
    });
  }
}

extension PontoGpsCollectionQueryWhereDistinct
    on QueryBuilder<PontoGpsCollection, PontoGpsCollection, QDistinct> {
  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QDistinct>
      distinctByAltitude() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'altitude');
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QDistinct>
      distinctByCapturadoEm() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'capturadoEm');
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QDistinct>
      distinctByHeading() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'heading');
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QDistinct>
      distinctByLatitude() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'latitude');
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QDistinct>
      distinctByLongitude() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'longitude');
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QDistinct>
      distinctByPrecisao() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'precisao');
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QDistinct>
      distinctByStatusSincronizacao({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'statusSincronizacao',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QDistinct>
      distinctByUuid({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'uuid', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QDistinct>
      distinctByVelocidadeKmh() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'velocidadeKmh');
    });
  }

  QueryBuilder<PontoGpsCollection, PontoGpsCollection, QDistinct>
      distinctByViagemId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'viagemId', caseSensitive: caseSensitive);
    });
  }
}

extension PontoGpsCollectionQueryProperty
    on QueryBuilder<PontoGpsCollection, PontoGpsCollection, QQueryProperty> {
  QueryBuilder<PontoGpsCollection, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<PontoGpsCollection, double?, QQueryOperations>
      altitudeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'altitude');
    });
  }

  QueryBuilder<PontoGpsCollection, DateTime, QQueryOperations>
      capturadoEmProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'capturadoEm');
    });
  }

  QueryBuilder<PontoGpsCollection, double?, QQueryOperations>
      headingProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'heading');
    });
  }

  QueryBuilder<PontoGpsCollection, double, QQueryOperations>
      latitudeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'latitude');
    });
  }

  QueryBuilder<PontoGpsCollection, double, QQueryOperations>
      longitudeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'longitude');
    });
  }

  QueryBuilder<PontoGpsCollection, double?, QQueryOperations>
      precisaoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'precisao');
    });
  }

  QueryBuilder<PontoGpsCollection, String, QQueryOperations>
      statusSincronizacaoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'statusSincronizacao');
    });
  }

  QueryBuilder<PontoGpsCollection, String, QQueryOperations> uuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'uuid');
    });
  }

  QueryBuilder<PontoGpsCollection, double?, QQueryOperations>
      velocidadeKmhProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'velocidadeKmh');
    });
  }

  QueryBuilder<PontoGpsCollection, String, QQueryOperations>
      viagemIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'viagemId');
    });
  }
}
