import 'package:data/data.dart';
import 'package:data_layers/data_layers.dart';
import 'package:exchangerate_api/datasources/currency_api_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class ExchangerateApiSource implements ApiService {
  final CurrencyApiService _apiService = CurrencyApiService();

  ExchangerateApiSource();

  @override
  Future<List<Currency>> getCurrencies() async {
    return (await _apiService.getCurrencies()).map(Currency.fromJson).toList();
  }

  @override
  Future<List<ExchangeRate>> getExchangeRates(Currency baseCurrency) async {
    final ratesData = await _apiService.getExchangeRates(baseCurrency.code);
    final currencies = await getCurrencies();

    final rates = ratesData['conversion_rates'] as Map<String, dynamic>;

    return rates.entries
        .map(
          (entry) => ExchangeRate(
            fromCurrency: baseCurrency,
            toCurrency: currencies.firstWhere((currency) => currency.code == entry.key),
            rate: entry.value is double ? entry.value as double : double.parse(entry.value.toString()),
            timestamp: DateTime.now(),
          ),
        )
        .toList();
  }

  @override
  Future<Map<DateTime, ExchangeRate>> getHistoricalRates(
    Currency baseCurrency,
    Currency toCurrency,
    DateTime fromDate,
    DateTime toDate,
  ) async {
    List<DateTime> days = [];
    for (int i = 0; i <= toDate.difference(fromDate).inDays; i++) {
      days.add(fromDate.add(Duration(days: i)));
    }

    final ratesData = await Future.wait(
      days.map(
        (date) async {
          final rateData = await _apiService.getHistoricalRates(baseCurrency.code, date);

          return ExchangeRate(
            fromCurrency: baseCurrency,
            toCurrency: toCurrency,
            rate: rateData['conversion_rates'][toCurrency.code] as double,
            timestamp: date,
          );
        },
      ),
    );

    return {for (final rate in ratesData) rate.timestamp: rate};
  }

  @override
  Future<double> convertCurrency({
    required Currency fromCurrency,
    required Currency toCurrency,
    required double amount,
  }) async {
    // Для Exchange Rate API конвертация через получение курса
    if (fromCurrency == toCurrency) return amount;

    final ratesData = await getExchangeRates(fromCurrency);
    final rates = ratesData.firstWhere((rate) => rate.toCurrency == toCurrency);

    return amount * rates.rate;
  }
}
