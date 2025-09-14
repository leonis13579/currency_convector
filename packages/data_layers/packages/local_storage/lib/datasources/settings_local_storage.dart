import 'package:injectable/injectable.dart';
import 'package:data/data.dart';
import 'package:isar/isar.dart';
import 'package:local_storage/services/isar_service.dart';
import 'package:local_storage/models/isar_settings.dart';

@injectable
class SettingsLocalStorage {
  final IsarService _isarService;

  SettingsLocalStorage(this._isarService);

  Future<Settings> getSettings() async {
    final isarSettings = await _isarService.isar.isarSettings.where().findFirst();

    if (isarSettings == null) {
      // Создаем настройки по умолчанию
      const defaultSettings = Settings(
        clearPeriod: ClearPeriod.oneWeek,
        rateSource: RateSource.centralBank,
      );
      await saveSettings(defaultSettings);
      return defaultSettings;
    }

    return Settings(
      clearPeriod: isarSettings.clearPeriod,
      rateSource: isarSettings.rateSource,
    );
  }

  Future<void> saveSettings(Settings settings) async {
    final isarSettings = IsarSettings()
      ..id = 0
      ..clearPeriod = settings.clearPeriod
      ..rateSource = settings.rateSource;

    await _isarService.isar.writeTxn(() async {
      await _isarService.isar.isarSettings.put(isarSettings);
    });
  }

  List<ClearPeriod> getClearPeriods() {
    return ClearPeriod.values;
  }

  List<RateSource> getRateSources() {
    return RateSource.values;
  }
}
