import 'package:data/data.dart';

abstract class CurrencyRepository {
  Future<List<Currency>> getAllCurrencies();
  Future<Currency?> getCurrencyByCode(String code);
  Future<List<Currency>> searchCurrencies(String query);
}
