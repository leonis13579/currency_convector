import 'package:data/data.dart';
import 'package:data_layers/src/factories/api_service_factory.dart';
import 'package:use_case/use_case.dart';
import 'package:injectable/injectable.dart';
import 'package:local_storage/local_storage.dart';

@Injectable(as: CurrencyRepository)
class CurrencyRepositoryImpl implements CurrencyRepository {
  final ApiServiceFactory _apiServiceFactory;
  final CurrencyLocalStorage _localStorage;
  final SettingsRepository _settingsRepository;

  CurrencyRepositoryImpl(
    this._apiServiceFactory,
    this._localStorage,
    this._settingsRepository,
  );

  @override
  Future<List<Currency>> getAllCurrencies() async {
    try {
      // Сначала пытаемся загрузить из кэша
      final cachedCurrencies = await _localStorage.getCachedCurrencies();
      if (cachedCurrencies.isNotEmpty) {
        return cachedCurrencies;
      }

      // Получаем настройки для выбора API
      final settings = await _settingsRepository.getSettings();
      final apiService = _apiServiceFactory.getApiService(settings.rateSource);

      // Если кэш пуст, загружаем из API
      final currencies = await apiService.getCurrencies();

      // Кэшируем результат
      await _localStorage.cacheCurrencies(currencies);
      return currencies;
    } catch (e) {
      // В случае ошибки возвращаем кэшированные данные
      return await _localStorage.getCachedCurrencies();
    }
  }

  @override
  Future<Currency?> getCurrencyByCode(String code) async {
    final currencies = await getAllCurrencies();
    try {
      return currencies.firstWhere((currency) => currency.code == code);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<Currency>> searchCurrencies(String query) async {
    final currencies = await getAllCurrencies();
    final lowercaseQuery = query.toLowerCase();

    return currencies
        .where((currency) =>
            currency.code.toLowerCase().contains(lowercaseQuery) ||
            currency.name.toLowerCase().contains(lowercaseQuery))
        .toList();
  }
}
