import 'package:data/data.dart';
import 'package:data_layers/src/factories/api_service_factory.dart';
import 'package:use_case/use_case.dart';
import 'package:injectable/injectable.dart';
import 'package:local_storage/local_storage.dart';

@Injectable(as: ConversionRepository)
class ConversionRepositoryImpl implements ConversionRepository {
  final ApiServiceFactory _apiServiceFactory;
  final CurrencyLocalStorage _localStorage;
  final SettingsRepository _settingsRepository;

  ConversionRepositoryImpl(
    this._apiServiceFactory,
    this._localStorage,
    this._settingsRepository,
  );

  @override
  Future<ConversionResult> convertCurrency(
    Currency fromCurrency,
    Currency toCurrency,
    double amount,
  ) async {
    if (fromCurrency == toCurrency) {
      return ConversionResult(
        fromCurrency: fromCurrency,
        toCurrency: toCurrency,
        amount: amount,
        convertedAmount: amount,
        rate: 1.0,
        timestamp: DateTime.now(),
      );
    }

    // Получаем настройки для выбора API
    final settings = await _settingsRepository.getSettings();
    final apiService = _apiServiceFactory.getApiService(settings.rateSource);

    // Используем метод конвертации API сервиса
    final convertedAmount = await apiService.convertCurrency(
      fromCurrency: fromCurrency,
      toCurrency: toCurrency,
      amount: amount,
    );

    // Получаем курс для сохранения в истории
    final ratesData = await apiService.getExchangeRates(fromCurrency);
    final rate = ratesData.firstWhere((rate) => rate.toCurrency == toCurrency).rate;

    return ConversionResult(
      fromCurrency: fromCurrency,
      toCurrency: toCurrency,
      amount: amount,
      convertedAmount: convertedAmount,
      rate: rate,
      timestamp: DateTime.now(),
    );
  }

  @override
  Future<List<ConversionResult>> getConversionHistory() async {
    return await _localStorage.getConversionHistory();
  }

  @override
  Future<void> saveConversion(ConversionResult result) async {
    await _localStorage.saveConversion(result);
  }

  @override
  Future<void> clearHistory() async {
    await _localStorage.clearHistory();
  }
}
