import 'package:data/src/currency.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'conversion_result.g.dart';

@JsonSerializable(explicitToJson: true)
class ConversionResult extends Equatable {
  final Currency fromCurrency;
  final Currency toCurrency;
  final double amount;
  final double convertedAmount;
  final double rate;
  final DateTime timestamp;

  const ConversionResult({
    required this.fromCurrency,
    required this.toCurrency,
    required this.amount,
    required this.convertedAmount,
    required this.rate,
    required this.timestamp,
  });

  factory ConversionResult.fromJson(Map<String, dynamic> json) => _$ConversionResultFromJson(json);
  Map<String, dynamic> toJson() => _$ConversionResultToJson(this);

  @override
  List<Object?> get props => [fromCurrency, toCurrency, amount, convertedAmount, rate, timestamp];
}
