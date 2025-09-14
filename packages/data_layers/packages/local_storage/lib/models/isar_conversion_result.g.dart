// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'isar_conversion_result.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetIsarConversionResultCollection on Isar {
  IsarCollection<IsarConversionResult> get isarConversionResults =>
      this.collection();
}

const IsarConversionResultSchema = CollectionSchema(
  name: r'IsarConversionResult',
  id: 3576862932649779562,
  properties: {
    r'amount': PropertySchema(
      id: 0,
      name: r'amount',
      type: IsarType.double,
    ),
    r'rate': PropertySchema(
      id: 1,
      name: r'rate',
      type: IsarType.double,
    ),
    r'result': PropertySchema(
      id: 2,
      name: r'result',
      type: IsarType.double,
    ),
    r'timestamp': PropertySchema(
      id: 3,
      name: r'timestamp',
      type: IsarType.dateTime,
    )
  },
  estimateSize: _isarConversionResultEstimateSize,
  serialize: _isarConversionResultSerialize,
  deserialize: _isarConversionResultDeserialize,
  deserializeProp: _isarConversionResultDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {
    r'fromCurrency': LinkSchema(
      id: -9061373680739628638,
      name: r'fromCurrency',
      target: r'IsarCurrency',
      single: true,
    ),
    r'toCurrency': LinkSchema(
      id: 2835489500027845644,
      name: r'toCurrency',
      target: r'IsarCurrency',
      single: true,
    )
  },
  embeddedSchemas: {},
  getId: _isarConversionResultGetId,
  getLinks: _isarConversionResultGetLinks,
  attach: _isarConversionResultAttach,
  version: '3.1.0+1',
);

int _isarConversionResultEstimateSize(
  IsarConversionResult object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _isarConversionResultSerialize(
  IsarConversionResult object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.amount);
  writer.writeDouble(offsets[1], object.rate);
  writer.writeDouble(offsets[2], object.result);
  writer.writeDateTime(offsets[3], object.timestamp);
}

IsarConversionResult _isarConversionResultDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = IsarConversionResult();
  object.amount = reader.readDouble(offsets[0]);
  object.id = id;
  object.rate = reader.readDouble(offsets[1]);
  object.result = reader.readDouble(offsets[2]);
  object.timestamp = reader.readDateTime(offsets[3]);
  return object;
}

P _isarConversionResultDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDouble(offset)) as P;
    case 1:
      return (reader.readDouble(offset)) as P;
    case 2:
      return (reader.readDouble(offset)) as P;
    case 3:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _isarConversionResultGetId(IsarConversionResult object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _isarConversionResultGetLinks(
    IsarConversionResult object) {
  return [object.fromCurrency, object.toCurrency];
}

void _isarConversionResultAttach(
    IsarCollection<dynamic> col, Id id, IsarConversionResult object) {
  object.id = id;
  object.fromCurrency
      .attach(col, col.isar.collection<IsarCurrency>(), r'fromCurrency', id);
  object.toCurrency
      .attach(col, col.isar.collection<IsarCurrency>(), r'toCurrency', id);
}

extension IsarConversionResultQueryWhereSort
    on QueryBuilder<IsarConversionResult, IsarConversionResult, QWhere> {
  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterWhere>
      anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension IsarConversionResultQueryWhere
    on QueryBuilder<IsarConversionResult, IsarConversionResult, QWhereClause> {
  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterWhereClause>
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

  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterWhereClause>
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
}

extension IsarConversionResultQueryFilter on QueryBuilder<IsarConversionResult,
    IsarConversionResult, QFilterCondition> {
  QueryBuilder<IsarConversionResult, IsarConversionResult,
      QAfterFilterCondition> amountEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'amount',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult,
      QAfterFilterCondition> amountGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'amount',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult,
      QAfterFilterCondition> amountLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'amount',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult,
      QAfterFilterCondition> amountBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'amount',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult,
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

  QueryBuilder<IsarConversionResult, IsarConversionResult,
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

  QueryBuilder<IsarConversionResult, IsarConversionResult,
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

  QueryBuilder<IsarConversionResult, IsarConversionResult,
      QAfterFilterCondition> rateEqualTo(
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

  QueryBuilder<IsarConversionResult, IsarConversionResult,
      QAfterFilterCondition> rateGreaterThan(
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

  QueryBuilder<IsarConversionResult, IsarConversionResult,
      QAfterFilterCondition> rateLessThan(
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

  QueryBuilder<IsarConversionResult, IsarConversionResult,
      QAfterFilterCondition> rateBetween(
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

  QueryBuilder<IsarConversionResult, IsarConversionResult,
      QAfterFilterCondition> resultEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'result',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult,
      QAfterFilterCondition> resultGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'result',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult,
      QAfterFilterCondition> resultLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'result',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult,
      QAfterFilterCondition> resultBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'result',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult,
      QAfterFilterCondition> timestampEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult,
      QAfterFilterCondition> timestampGreaterThan(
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

  QueryBuilder<IsarConversionResult, IsarConversionResult,
      QAfterFilterCondition> timestampLessThan(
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

  QueryBuilder<IsarConversionResult, IsarConversionResult,
      QAfterFilterCondition> timestampBetween(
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

extension IsarConversionResultQueryObject on QueryBuilder<IsarConversionResult,
    IsarConversionResult, QFilterCondition> {}

extension IsarConversionResultQueryLinks on QueryBuilder<IsarConversionResult,
    IsarConversionResult, QFilterCondition> {
  QueryBuilder<IsarConversionResult, IsarConversionResult,
      QAfterFilterCondition> fromCurrency(FilterQuery<IsarCurrency> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'fromCurrency');
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult,
      QAfterFilterCondition> fromCurrencyIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'fromCurrency', 0, true, 0, true);
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult,
      QAfterFilterCondition> toCurrency(FilterQuery<IsarCurrency> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'toCurrency');
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult,
      QAfterFilterCondition> toCurrencyIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'toCurrency', 0, true, 0, true);
    });
  }
}

extension IsarConversionResultQuerySortBy
    on QueryBuilder<IsarConversionResult, IsarConversionResult, QSortBy> {
  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterSortBy>
      sortByAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.asc);
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterSortBy>
      sortByAmountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.desc);
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterSortBy>
      sortByRate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rate', Sort.asc);
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterSortBy>
      sortByRateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rate', Sort.desc);
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterSortBy>
      sortByResult() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'result', Sort.asc);
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterSortBy>
      sortByResultDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'result', Sort.desc);
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterSortBy>
      sortByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.asc);
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterSortBy>
      sortByTimestampDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.desc);
    });
  }
}

extension IsarConversionResultQuerySortThenBy
    on QueryBuilder<IsarConversionResult, IsarConversionResult, QSortThenBy> {
  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterSortBy>
      thenByAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.asc);
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterSortBy>
      thenByAmountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.desc);
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterSortBy>
      thenByRate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rate', Sort.asc);
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterSortBy>
      thenByRateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rate', Sort.desc);
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterSortBy>
      thenByResult() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'result', Sort.asc);
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterSortBy>
      thenByResultDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'result', Sort.desc);
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterSortBy>
      thenByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.asc);
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult, QAfterSortBy>
      thenByTimestampDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.desc);
    });
  }
}

extension IsarConversionResultQueryWhereDistinct
    on QueryBuilder<IsarConversionResult, IsarConversionResult, QDistinct> {
  QueryBuilder<IsarConversionResult, IsarConversionResult, QDistinct>
      distinctByAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'amount');
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult, QDistinct>
      distinctByRate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'rate');
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult, QDistinct>
      distinctByResult() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'result');
    });
  }

  QueryBuilder<IsarConversionResult, IsarConversionResult, QDistinct>
      distinctByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'timestamp');
    });
  }
}

extension IsarConversionResultQueryProperty on QueryBuilder<
    IsarConversionResult, IsarConversionResult, QQueryProperty> {
  QueryBuilder<IsarConversionResult, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<IsarConversionResult, double, QQueryOperations>
      amountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'amount');
    });
  }

  QueryBuilder<IsarConversionResult, double, QQueryOperations> rateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'rate');
    });
  }

  QueryBuilder<IsarConversionResult, double, QQueryOperations>
      resultProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'result');
    });
  }

  QueryBuilder<IsarConversionResult, DateTime, QQueryOperations>
      timestampProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'timestamp');
    });
  }
}
