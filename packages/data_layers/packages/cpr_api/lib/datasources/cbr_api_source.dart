import 'package:cpr_api/datasources/cbr_api_service.dart';
import 'package:data/data.dart';
import 'package:data_layers/data_layers.dart';
import 'package:injectable/injectable.dart';

@injectable
class CbrApiSource implements ApiService {
  final CbrApiService _apiService = CbrApiService();

  @override
  Future<List<Currency>> getCurrencies() async {
    final currencies = await _apiService.getCurrencies();

    return [
      Currency(
        code: 'RUB',
        name: 'Рубль',
      ),
      ...currencies.map(Currency.fromJson),
    ];
  }

  @override
  Future<List<ExchangeRate>> getExchangeRates(Currency baseCurrency) async {
    // CBR API всегда возвращает курсы относительно RUB
    if (baseCurrency.code != 'RUB') {
      throw Exception('CBR API only supports RUB as base currency');
    }

    final currencies = await getCurrencies();

    final ratesData = await _apiService.getExchangeRates();

    return ratesData.entries
        .map(
          (entry) => ExchangeRate(
            fromCurrency: baseCurrency,
            toCurrency: currencies.firstWhere((currency) => currency.code == entry.key),
            rate: 1 / (entry.value as double),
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
    if (baseCurrency.code != 'RUB') {
      throw Exception('CBR API only supports RUB as base currency');
    }

    List<DateTime> days = [];
    for (int i = 0; i <= toDate.difference(fromDate).inDays; i++) {
      days.add(fromDate.add(Duration(days: i)));
    }

    final ratesData = await Future.wait(
      days.map(
        (date) async {
          final rateData = await _apiService.getExchangeRates(date: date);

          return ExchangeRate(
            fromCurrency: baseCurrency,
            toCurrency: toCurrency,
            rate: 1 / (rateData[toCurrency.code] as double),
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
    if (fromCurrency == toCurrency) return amount;

    final ratesData = await getExchangeRates(fromCurrency);
    final rates = ratesData.firstWhere((rate) => rate.toCurrency == toCurrency);

    return amount * rates.rate;
  }
}
