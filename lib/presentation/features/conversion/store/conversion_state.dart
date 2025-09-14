import 'package:equatable/equatable.dart';
import 'package:data/data.dart';

abstract class ConversionState extends Equatable {
  const ConversionState();

  @override
  List<Object?> get props => [];
}

class ConversionInitial extends ConversionState {
  const ConversionInitial();
}

class ConversionLoading extends ConversionState {
  const ConversionLoading();
}

class ConversionLoaded extends ConversionState {
  final List<Currency> currencies;
  final Currency? fromCurrency;
  final Currency? toCurrency;
  final ConversionResult? conversionResult;
  final List<ConversionResult> conversionHistory;
  final String amount;

  const ConversionLoaded({
    required this.currencies,
    this.fromCurrency,
    this.toCurrency,
    this.conversionResult,
    required this.conversionHistory,
    required this.amount,
  });

  @override
  List<Object?> get props => [
        currencies,
        fromCurrency,
        toCurrency,
        conversionResult,
        conversionHistory,
        amount,
      ];

  ConversionLoaded copyWith({
    List<Currency>? currencies,
    Currency? fromCurrency,
    Currency? toCurrency,
    ConversionResult? conversionResult,
    List<ConversionResult>? conversionHistory,
    String? amount,
  }) {
    return ConversionLoaded(
      currencies: currencies ?? this.currencies,
      fromCurrency: fromCurrency ?? this.fromCurrency,
      toCurrency: toCurrency ?? this.toCurrency,
      conversionResult: conversionResult ?? this.conversionResult,
      conversionHistory: conversionHistory ?? this.conversionHistory,
      amount: amount ?? this.amount,
    );
  }
}

class ConversionError extends ConversionState {
  final String message;

  const ConversionError(this.message);

  @override
  List<Object> get props => [message];
}
