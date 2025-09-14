import 'package:data/data.dart';
import 'package:injectable/injectable.dart';
import 'package:local_storage/local_storage.dart';
import 'package:use_case/use_case.dart';

@Injectable(as: SettingsRepository)
class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsLocalStorage _settingsLocalStorage;
  final CurrencyLocalStorage _currencyLocalStorage;
  final ExchangeLocalStorage _exchangeLocalStorage;

  SettingsRepositoryImpl(this._settingsLocalStorage, this._currencyLocalStorage, this._exchangeLocalStorage);

  @override
  Future<Settings> getSettings() async {
    return await _settingsLocalStorage.getSettings();
  }

  @override
  Future<void> updateSettings(Settings settings) async {
    // Получаем текущие настройки
    final currentSettings = await _settingsLocalStorage.getSettings();

    // Проверяем, изменился ли источник курсов
    final rateSourceChanged = currentSettings.rateSource != settings.rateSource;

    // Сохраняем новые настройки
    await _settingsLocalStorage.saveSettings(settings);

    // Если изменился источник курсов, сбрасываем локальные данные
    if (rateSourceChanged) {
      await _clearLocalData();
    }
  }

  /// Сброс локальных данных при смене источника курсов
  Future<void> _clearLocalData() async {
    try {
      // Очищаем кэш валют
      await _currencyLocalStorage.clearAllData();

      // Очищаем кэш курсов валют
      await _exchangeLocalStorage.clearAllData();

      // Можно добавить логирование для отладки
      // ignore: avoid_print
      print('Local data cleared due to rate source change');
    } catch (e) {
      // Логируем ошибку, но не прерываем выполнение
      // ignore: avoid_print
      print('Error clearing local data: $e');
    }
  }
}
