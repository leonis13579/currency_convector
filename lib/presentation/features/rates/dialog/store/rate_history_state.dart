import 'package:equatable/equatable.dart';
import 'package:data/data.dart';

abstract class RateHistoryState extends Equatable {
  const RateHistoryState();

  @override
  List<Object?> get props => [];
}

class RateHistoryInitial extends RateHistoryState {
  const RateHistoryInitial();
}

class RateHistoryLoading extends RateHistoryState {
  const RateHistoryLoading();
}

class RateHistoryLoaded extends RateHistoryState {
  final Currency fromCurrency;
  final Currency toCurrency;
  final Map<DateTime, ExchangeRate> history;

  const RateHistoryLoaded({
    required this.fromCurrency,
    required this.toCurrency,
    required this.history,
  });

  @override
  List<Object?> get props => [fromCurrency, toCurrency, history];
}

class RateHistoryError extends RateHistoryState {
  final String message;

  const RateHistoryError(this.message);

  @override
  List<Object> get props => [message];
}
