// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'isar_settings.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetIsarSettingsCollection on Isar {
  IsarCollection<IsarSettings> get isarSettings => this.collection();
}

const IsarSettingsSchema = CollectionSchema(
  name: r'IsarSettings',
  id: -2003972169886166418,
  properties: {
    r'clearPeriod': PropertySchema(
      id: 0,
      name: r'clearPeriod',
      type: IsarType.string,
      enumMap: _IsarSettingsclearPeriodEnumValueMap,
    ),
    r'rateSource': PropertySchema(
      id: 1,
      name: r'rateSource',
      type: IsarType.string,
      enumMap: _IsarSettingsrateSourceEnumValueMap,
    )
  },
  estimateSize: _isarSettingsEstimateSize,
  serialize: _isarSettingsSerialize,
  deserialize: _isarSettingsDeserialize,
  deserializeProp: _isarSettingsDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _isarSettingsGetId,
  getLinks: _isarSettingsGetLinks,
  attach: _isarSettingsAttach,
  version: '3.1.0+1',
);

int _isarSettingsEstimateSize(
  IsarSettings object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.clearPeriod.name.length * 3;
  bytesCount += 3 + object.rateSource.name.length * 3;
  return bytesCount;
}

void _isarSettingsSerialize(
  IsarSettings object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.clearPeriod.name);
  writer.writeString(offsets[1], object.rateSource.name);
}

IsarSettings _isarSettingsDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = IsarSettings();
  object.clearPeriod = _IsarSettingsclearPeriodValueEnumMap[
          reader.readStringOrNull(offsets[0])] ??
      ClearPeriod.oneDay;
  object.id = id;
  object.rateSource = _IsarSettingsrateSourceValueEnumMap[
          reader.readStringOrNull(offsets[1])] ??
      RateSource.exchangerate;
  return object;
}

P _isarSettingsDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (_IsarSettingsclearPeriodValueEnumMap[
              reader.readStringOrNull(offset)] ??
          ClearPeriod.oneDay) as P;
    case 1:
      return (_IsarSettingsrateSourceValueEnumMap[
              reader.readStringOrNull(offset)] ??
          RateSource.exchangerate) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _IsarSettingsclearPeriodEnumValueMap = {
  r'oneDay': r'oneDay',
  r'oneWeek': r'oneWeek',
  r'oneMonth': r'oneMonth',
  r'never': r'never',
};
const _IsarSettingsclearPeriodValueEnumMap = {
  r'oneDay': ClearPeriod.oneDay,
  r'oneWeek': ClearPeriod.oneWeek,
  r'oneMonth': ClearPeriod.oneMonth,
  r'never': ClearPeriod.never,
};
const _IsarSettingsrateSourceEnumValueMap = {
  r'exchangerate': r'exchangerate',
  r'centralBank': r'centralBank',
};
const _IsarSettingsrateSourceValueEnumMap = {
  r'exchangerate': RateSource.exchangerate,
  r'centralBank': RateSource.centralBank,
};

Id _isarSettingsGetId(IsarSettings object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _isarSettingsGetLinks(IsarSettings object) {
  return [];
}

void _isarSettingsAttach(
    IsarCollection<dynamic> col, Id id, IsarSettings object) {
  object.id = id;
}

extension IsarSettingsQueryWhereSort
    on QueryBuilder<IsarSettings, IsarSettings, QWhere> {
  QueryBuilder<IsarSettings, IsarSettings, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension IsarSettingsQueryWhere
    on QueryBuilder<IsarSettings, IsarSettings, QWhereClause> {
  QueryBuilder<IsarSettings, IsarSettings, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterWhereClause> idNotEqualTo(
      Id id) {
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

  QueryBuilder<IsarSettings, IsarSettings, QAfterWhereClause> idGreaterThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterWhereClause> idBetween(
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

extension IsarSettingsQueryFilter
    on QueryBuilder<IsarSettings, IsarSettings, QFilterCondition> {
  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition>
      clearPeriodEqualTo(
    ClearPeriod value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'clearPeriod',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition>
      clearPeriodGreaterThan(
    ClearPeriod value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'clearPeriod',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition>
      clearPeriodLessThan(
    ClearPeriod value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'clearPeriod',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition>
      clearPeriodBetween(
    ClearPeriod lower,
    ClearPeriod upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'clearPeriod',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition>
      clearPeriodStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'clearPeriod',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition>
      clearPeriodEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'clearPeriod',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition>
      clearPeriodContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'clearPeriod',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition>
      clearPeriodMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'clearPeriod',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition>
      clearPeriodIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'clearPeriod',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition>
      clearPeriodIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'clearPeriod',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition> idBetween(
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

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition>
      rateSourceEqualTo(
    RateSource value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'rateSource',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition>
      rateSourceGreaterThan(
    RateSource value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'rateSource',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition>
      rateSourceLessThan(
    RateSource value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'rateSource',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition>
      rateSourceBetween(
    RateSource lower,
    RateSource upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'rateSource',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition>
      rateSourceStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'rateSource',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition>
      rateSourceEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'rateSource',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition>
      rateSourceContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'rateSource',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition>
      rateSourceMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'rateSource',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition>
      rateSourceIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'rateSource',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterFilterCondition>
      rateSourceIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'rateSource',
        value: '',
      ));
    });
  }
}

extension IsarSettingsQueryObject
    on QueryBuilder<IsarSettings, IsarSettings, QFilterCondition> {}

extension IsarSettingsQueryLinks
    on QueryBuilder<IsarSettings, IsarSettings, QFilterCondition> {}

extension IsarSettingsQuerySortBy
    on QueryBuilder<IsarSettings, IsarSettings, QSortBy> {
  QueryBuilder<IsarSettings, IsarSettings, QAfterSortBy> sortByClearPeriod() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'clearPeriod', Sort.asc);
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterSortBy>
      sortByClearPeriodDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'clearPeriod', Sort.desc);
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterSortBy> sortByRateSource() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rateSource', Sort.asc);
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterSortBy>
      sortByRateSourceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rateSource', Sort.desc);
    });
  }
}

extension IsarSettingsQuerySortThenBy
    on QueryBuilder<IsarSettings, IsarSettings, QSortThenBy> {
  QueryBuilder<IsarSettings, IsarSettings, QAfterSortBy> thenByClearPeriod() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'clearPeriod', Sort.asc);
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterSortBy>
      thenByClearPeriodDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'clearPeriod', Sort.desc);
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterSortBy> thenByRateSource() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rateSource', Sort.asc);
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QAfterSortBy>
      thenByRateSourceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rateSource', Sort.desc);
    });
  }
}

extension IsarSettingsQueryWhereDistinct
    on QueryBuilder<IsarSettings, IsarSettings, QDistinct> {
  QueryBuilder<IsarSettings, IsarSettings, QDistinct> distinctByClearPeriod(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'clearPeriod', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarSettings, IsarSettings, QDistinct> distinctByRateSource(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'rateSource', caseSensitive: caseSensitive);
    });
  }
}

extension IsarSettingsQueryProperty
    on QueryBuilder<IsarSettings, IsarSettings, QQueryProperty> {
  QueryBuilder<IsarSettings, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<IsarSettings, ClearPeriod, QQueryOperations>
      clearPeriodProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'clearPeriod');
    });
  }

  QueryBuilder<IsarSettings, RateSource, QQueryOperations>
      rateSourceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'rateSource');
    });
  }
}
