import 'package:data/data.dart';
import 'package:isar/isar.dart';

part 'isar_currency.g.dart';

@collection
class IsarCurrency {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String code;

  late String name;
  late String? cbrId;

  IsarCurrency();
}

extension IsarCurrencyExtension on IsarCurrency {
  Currency toCurrency() => Currency(code: code, name: name, cbrId: cbrId);
}
