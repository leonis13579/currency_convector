// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'isar_exchange_rate.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetIsarExchangeRateCollection on Isar {
  IsarCollection<IsarExchangeRate> get isarExchangeRates => this.collection();
}

const IsarExchangeRateSchema = CollectionSchema(
  name: r'IsarExchangeRate',
  id: -7373954697406956391,
  properties: {
    r'rate': PropertySchema(
      id: 0,
      name: r'rate',
      type: IsarType.double,
    ),
    r'timestamp': PropertySchema(
      id: 1,
      name: r'timestamp',
      type: IsarType.dateTime,
    )
  },
  estimateSize: _isarExchangeRateEstimateSize,
  serialize: _isarExchangeRateSerialize,
  deserialize: _isarExchangeRateDeserialize,
  deserializeProp: _isarExchangeRateDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {
    r'fromCurrency': LinkSchema(
      id: 918720932497021169,
      name: r'fromCurrency',
      target: r'IsarCurrency',
      single: true,
    ),
    r'toCurrency': LinkSchema(
      id: 3092833097255998049,
      name: r'toCurrency',
      target: r'IsarCurrency',
      single: true,
    )
  },
  embeddedSchemas: {},
  getId: _isarExchangeRateGetId,
  getLinks: _isarExchangeRateGetLinks,
  attach: _isarExchangeRateAttach,
  version: '3.1.0+1',
);

int _isarExchangeRateEstimateSize(
  IsarExchangeRate object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _isarExchangeRateSerialize(
  IsarExchangeRate object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.rate);
  writer.writeDateTime(offsets[1], object.timestamp);
}

IsarExchangeRate _isarExchangeRateDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = IsarExchangeRate();
  object.id = id;
  object.rate = reader.readDouble(offsets[0]);
  object.timestamp = reader.readDateTime(offsets[1]);
  return object;
}

P _isarExchangeRateDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDouble(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _isarExchangeRateGetId(IsarExchangeRate object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _isarExchangeRateGetLinks(IsarExchangeRate object) {
  return [object.fromCurrency, object.toCurrency];
}

void _isarExchangeRateAttach(
    IsarCollection<dynamic> col, Id id, IsarExchangeRate object) {
  object.id = id;
  object.fromCurrency
      .attach(col, col.isar.collection<IsarCurrency>(), r'fromCurrency', id);
  object.toCurrency
      .attach(col, col.isar.collection<IsarCurrency>(), r'toCurrency', id);
}

extension IsarExchangeRateQueryWhereSort
    on QueryBuilder<IsarExchangeRate, IsarExchangeRate, QWhere> {
  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension IsarExchangeRateQueryWhere
    on QueryBuilder<IsarExchangeRate, IsarExchangeRate, QWhereClause> {
  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterWhereClause>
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

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterWhereClause> idBetween(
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
}

extension IsarExchangeRateQueryFilter
    on QueryBuilder<IsarExchangeRate, IsarExchangeRate, QFilterCondition> {
  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterFilterCondition>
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

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterFilterCondition>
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

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterFilterCondition>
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

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterFilterCondition>
      rateEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'rate',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterFilterCondition>
      rateGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'rate',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterFilterCondition>
      rateLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'rate',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterFilterCondition>
      rateBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'rate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterFilterCondition>
      timestampEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterFilterCondition>
      timestampGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterFilterCondition>
      timestampLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterFilterCondition>
      timestampBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'timestamp',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension IsarExchangeRateQueryObject
    on QueryBuilder<IsarExchangeRate, IsarExchangeRate, QFilterCondition> {}

extension IsarExchangeRateQueryLinks
    on QueryBuilder<IsarExchangeRate, IsarExchangeRate, QFilterCondition> {
  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterFilterCondition>
      fromCurrency(FilterQuery<IsarCurrency> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'fromCurrency');
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterFilterCondition>
      fromCurrencyIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'fromCurrency', 0, true, 0, true);
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterFilterCondition>
      toCurrency(FilterQuery<IsarCurrency> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'toCurrency');
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterFilterCondition>
      toCurrencyIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'toCurrency', 0, true, 0, true);
    });
  }
}

extension IsarExchangeRateQuerySortBy
    on QueryBuilder<IsarExchangeRate, IsarExchangeRate, QSortBy> {
  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterSortBy> sortByRate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rate', Sort.asc);
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterSortBy>
      sortByRateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rate', Sort.desc);
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterSortBy>
      sortByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.asc);
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterSortBy>
      sortByTimestampDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.desc);
    });
  }
}

extension IsarExchangeRateQuerySortThenBy
    on QueryBuilder<IsarExchangeRate, IsarExchangeRate, QSortThenBy> {
  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterSortBy> thenByRate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rate', Sort.asc);
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterSortBy>
      thenByRateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rate', Sort.desc);
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterSortBy>
      thenByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.asc);
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QAfterSortBy>
      thenByTimestampDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.desc);
    });
  }
}

extension IsarExchangeRateQueryWhereDistinct
    on QueryBuilder<IsarExchangeRate, IsarExchangeRate, QDistinct> {
  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QDistinct> distinctByRate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'rate');
    });
  }

  QueryBuilder<IsarExchangeRate, IsarExchangeRate, QDistinct>
      distinctByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'timestamp');
    });
  }
}

extension IsarExchangeRateQueryProperty
    on QueryBuilder<IsarExchangeRate, IsarExchangeRate, QQueryProperty> {
  QueryBuilder<IsarExchangeRate, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<IsarExchangeRate, double, QQueryOperations> rateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'rate');
    });
  }

  QueryBuilder<IsarExchangeRate, DateTime, QQueryOperations>
      timestampProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'timestamp');
    });
  }
}
