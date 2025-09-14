import 'package:data/data.dart';
import 'package:data_layers/data_layers.dart';
import 'package:data_layers/src/factories/api_service_factory.dart';
import 'package:use_case/use_case.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ExchangeRateRepository)
class ExchangeRateRepositoryImpl implements ExchangeRateRepository {
  final ApiServiceFactory _apiServiceFactory;
  final SettingsRepository _settingsRepository;
  final ExchangeLocalStorage _exchangeLocalStorage;

  ExchangeRateRepositoryImpl(
    this._apiServiceFactory,
    this._settingsRepository,
    this._exchangeLocalStorage,
  );

  @override
  Future<List<ExchangeRate>> getExchangeRates(Currency baseCurrency) async {
    // Сначала пытаемся загрузить из кэша
    final exchangeRates = await _exchangeLocalStorage.getCachedExchangeRates(baseCurrency);
    if (exchangeRates.isNotEmpty) {
      return exchangeRates;
    }

    // Получаем настройки для выбора API
    final settings = await _settingsRepository.getSettings();
    final apiService = _apiServiceFactory.getApiService(settings.rateSource);

    final rates = await apiService.getExchangeRates(baseCurrency);

    // Кэшируем результат
    await _exchangeLocalStorage.cacheExchangeRates(rates);

    return rates;
  }

  @override
  Future<Map<DateTime, ExchangeRate>> getHistoricalRates(
    Currency fromCurrency,
    Currency toCurrency,
    DateTime startDate,
    DateTime endDate,
  ) async {
    // Получаем настройки для выбора API
    final settings = await _settingsRepository.getSettings();
    final apiService = _apiServiceFactory.getApiService(settings.rateSource);

    final historicalRates = await apiService.getHistoricalRates(fromCurrency, toCurrency, startDate, endDate);

    return historicalRates;
  }
}
