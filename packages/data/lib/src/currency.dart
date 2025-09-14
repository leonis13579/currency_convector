import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'currency.g.dart';

@JsonSerializable()
class Currency extends Equatable {
  final String code;
  final String name;
  final String? cbrId;

  String get symbol => _symbols[code] ?? code;

  static const Map<String, String> _symbols = {
    'USD': '\$',
    'EUR': '€',
    'GBP': '£',
    'JPY': '¥',
    'RUB': '₽',
    'CNY': '¥',
    'INR': '₹',
    'KRW': '₩',
  };

  const Currency({
    required this.code,
    required this.name,
    this.cbrId,
  });

  factory Currency.fromJson(Map<String, dynamic> json) => _$CurrencyFromJson(json);
  Map<String, dynamic> toJson() => _$CurrencyToJson(this);

  @override
  List<Object?> get props => [code, name, symbol];
}
