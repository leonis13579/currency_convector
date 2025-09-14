import 'package:data/data.dart';

abstract class ExchangeRateRepository {
  Future<List<ExchangeRate>> getExchangeRates(Currency baseCurrency);
  Future<Map<DateTime, ExchangeRate>> getHistoricalRates(
    Currency fromCurrency,
    Currency toCurrency,
    DateTime startDate,
    DateTime endDate,
  );
}
