import 'package:data/src/currency.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'exchange_rate.g.dart';

@JsonSerializable(explicitToJson: true)
class ExchangeRate extends Equatable {
  final Currency fromCurrency;
  final Currency toCurrency;
  final double rate;
  final DateTime timestamp;

  const ExchangeRate({
    required this.fromCurrency,
    required this.toCurrency,
    required this.rate,
    required this.timestamp,
  });

  factory ExchangeRate.fromJson(Map<String, dynamic> json) => _$ExchangeRateFromJson(json);
  Map<String, dynamic> toJson() => _$ExchangeRateToJson(this);

  @override
  List<Object?> get props => [fromCurrency, toCurrency, rate, timestamp];
}
