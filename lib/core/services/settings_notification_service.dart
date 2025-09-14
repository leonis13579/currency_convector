import 'dart:async';

/// Сервис для уведомления других кубитов об изменениях в настройках
class SettingsNotificationService {
  static final SettingsNotificationService _instance = SettingsNotificationService._internal();
  factory SettingsNotificationService() => _instance;
  SettingsNotificationService._internal();

  final StreamController<SettingsChangeType> _settingsChangeController =
      StreamController<SettingsChangeType>.broadcast();

  /// Поток изменений настроек
  Stream<SettingsChangeType> get settingsChanges => _settingsChangeController.stream;

  /// Уведомить об изменении настроек
  void notifySettingsChanged(SettingsChangeType changeType) {
    _settingsChangeController.add(changeType);
  }

  /// Освободить ресурсы
  void dispose() {
    _settingsChangeController.close();
  }
}

/// Типы изменений в настройках
enum SettingsChangeType {
  clearPeriodChanged,
  rateSourceChanged,
}
