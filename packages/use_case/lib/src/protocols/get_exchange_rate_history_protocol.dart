import 'package:data/data.dart';

abstract class GetExchangeRateHistoryProtocol {
  Future<Map<DateTime, ExchangeRate>> call(Currency fromCurrency, Currency toCurrency);
}
