import 'package:isar/isar.dart';
import 'package:local_storage/models/isar_currency.dart';

part 'isar_exchange_rate.g.dart';

@collection
class IsarExchangeRate {
  Id id = Isar.autoIncrement;

  final fromCurrency = IsarLink<IsarCurrency>();
  final toCurrency = IsarLink<IsarCurrency>();

  late DateTime timestamp;
  late double rate;
}
