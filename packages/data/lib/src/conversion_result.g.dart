// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversion_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConversionResult _$ConversionResultFromJson(Map<String, dynamic> json) =>
    ConversionResult(
      fromCurrency:
          Currency.fromJson(json['fromCurrency'] as Map<String, dynamic>),
      toCurrency: Currency.fromJson(json['toCurrency'] as Map<String, dynamic>),
      amount: (json['amount'] as num).toDouble(),
      convertedAmount: (json['convertedAmount'] as num).toDouble(),
      rate: (json['rate'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$ConversionResultToJson(ConversionResult instance) =>
    <String, dynamic>{
      'fromCurrency': instance.fromCurrency.toJson(),
      'toCurrency': instance.toCurrency.toJson(),
      'amount': instance.amount,
      'convertedAmount': instance.convertedAmount,
      'rate': instance.rate,
      'timestamp': instance.timestamp.toIso8601String(),
    };
