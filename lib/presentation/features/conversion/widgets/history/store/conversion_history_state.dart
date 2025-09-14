import 'package:equatable/equatable.dart';
import 'package:data/data.dart';

abstract class ConversionHistoryState extends Equatable {
  const ConversionHistoryState();

  @override
  List<Object?> get props => [];
}

class ConversionHistoryInitial extends ConversionHistoryState {
  const ConversionHistoryInitial();
}

class ConversionHistoryLoading extends ConversionHistoryState {
  const ConversionHistoryLoading();
}

class ConversionHistoryLoaded extends ConversionHistoryState {
  final List<ConversionResult> history;

  const ConversionHistoryLoaded({
    required this.history,
  });

  @override
  List<Object?> get props => [history];
}

class ConversionHistoryError extends ConversionHistoryState {
  final String message;

  const ConversionHistoryError(this.message);

  @override
  List<Object> get props => [message];
}
