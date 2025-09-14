import 'package:isar/isar.dart';
import 'package:local_storage/models/isar_currency.dart';

part 'isar_conversion_result.g.dart';

@collection
class IsarConversionResult {
  Id id = Isar.autoIncrement;

  final fromCurrency = IsarLink<IsarCurrency>();
  final toCurrency = IsarLink<IsarCurrency>();

  late double amount;
  late double result;
  late double rate;
  late DateTime timestamp;

  IsarConversionResult();
}
