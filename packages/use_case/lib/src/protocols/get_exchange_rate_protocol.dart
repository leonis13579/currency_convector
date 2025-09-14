import 'package:data/data.dart';

abstract class GetExchangeRateProtocol {
  Future<List<ExchangeRate>> call(Currency fromCurrency);
}
