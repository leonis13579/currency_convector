import 'package:isar/isar.dart';
import 'package:data/data.dart';

part 'isar_settings.g.dart';

@Collection()
class IsarSettings {
  Id id = Isar.autoIncrement;

  @Name('clearPeriod')
  @Enumerated(EnumType.name)
  ClearPeriod clearPeriod = ClearPeriod.oneWeek;

  @Name('rateSource')
  @Enumerated(EnumType.name)
  RateSource rateSource = RateSource.centralBank;
}
