import 'package:data/data.dart';
import 'package:equatable/equatable.dart';

abstract class SettingsState extends Equatable {
  const SettingsState();

  @override
  List<Object?> get props => [];
}

class SettingsInitial extends SettingsState {
  const SettingsInitial();
}

class SettingsLoading extends SettingsState {
  const SettingsLoading();
}

class SettingsLoaded extends SettingsState {
  final ClearPeriod clearPeriod;
  final RateSource rateSource;

  const SettingsLoaded({
    required this.clearPeriod,
    required this.rateSource,
  });

  @override
  List<Object> get props => [
        clearPeriod,
        rateSource,
      ];

  SettingsLoaded copyWith({
    ClearPeriod? clearPeriod,
    RateSource? rateSource,
  }) {
    return SettingsLoaded(
      clearPeriod: clearPeriod ?? this.clearPeriod,
      rateSource: rateSource ?? this.rateSource,
    );
  }
}

class SettingsError extends SettingsState {
  final String message;

  const SettingsError(this.message);

  @override
  List<Object> get props => [message];
}
