// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exchange_rate.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExchangeRate _$ExchangeRateFromJson(Map<String, dynamic> json) => ExchangeRate(
      fromCurrency:
          Currency.fromJson(json['fromCurrency'] as Map<String, dynamic>),
      toCurrency: Currency.fromJson(json['toCurrency'] as Map<String, dynamic>),
      rate: (json['rate'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$ExchangeRateToJson(ExchangeRate instance) =>
    <String, dynamic>{
      'fromCurrency': instance.fromCurrency.toJson(),
      'toCurrency': instance.toCurrency.toJson(),
      'rate': instance.rate,
      'timestamp': instance.timestamp.toIso8601String(),
    };
