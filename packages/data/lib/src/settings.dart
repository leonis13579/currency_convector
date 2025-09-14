import 'package:equatable/equatable.dart';

enum ClearPeriod {
  oneDay('1 день'),
  oneWeek('1 неделя'),
  oneMonth('1 месяц'),
  never('Никогда');

  const ClearPeriod(this.displayName);
  final String displayName;
}

enum RateSource {
  exchangerate('Exchangerate'),
  centralBank('Центральный Банк');

  const RateSource(this.displayName);
  final String displayName;
}

class Settings extends Equatable {
  final ClearPeriod clearPeriod;
  final RateSource rateSource;

  const Settings({
    required this.clearPeriod,
    required this.rateSource,
  });

  Settings copyWith({
    ClearPeriod? clearPeriod,
    RateSource? rateSource,
  }) {
    return Settings(
      clearPeriod: clearPeriod ?? this.clearPeriod,
      rateSource: rateSource ?? this.rateSource,
    );
  }

  @override
  List<Object?> get props => [clearPeriod, rateSource];
}
