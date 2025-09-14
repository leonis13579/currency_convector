import 'package:equatable/equatable.dart';
import 'package:data/data.dart';

abstract class RatesState extends Equatable {
  const RatesState();

  @override
  List<Object?> get props => [];
}

class RatesInitial extends RatesState {
  const RatesInitial();
}

class RatesLoading extends RatesState {
  const RatesLoading();
}

class RatesLoaded extends RatesState {
  final List<Currency> currencies;
  final Currency? selectedCurrency;
  final List<ExchangeRate> exchangeRates; // Курсы выбранной валюты к остальным

  const RatesLoaded({
    required this.currencies,
    this.selectedCurrency,
    required this.exchangeRates,
  });

  @override
  List<Object?> get props => [
        currencies,
        selectedCurrency,
        exchangeRates,
      ];

  RatesLoaded copyWith({
    List<Currency>? currencies,
    Currency? selectedCurrency,
    List<ExchangeRate>? exchangeRates,
  }) {
    return RatesLoaded(
      currencies: currencies ?? this.currencies,
      selectedCurrency: selectedCurrency ?? this.selectedCurrency,
      exchangeRates: exchangeRates ?? this.exchangeRates,
    );
  }
}

class RatesError extends RatesState {
  final String message;

  const RatesError(this.message);

  @override
  List<Object> get props => [message];
}
