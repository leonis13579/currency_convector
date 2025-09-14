# Переключение источника курсов валют с автоматическим сбросом данных

## Обзор

При смене настройки `RateSource` система автоматически сбрасывает локальные данные для обеспечения корректности данных от нового источника.

## Принцип работы

### 1. Обнаружение изменения источника

При вызове `updateSettings()` система сравнивает текущий `RateSource` с новым:

```dart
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
```

### 2. Сброс локальных данных

При изменении источника курсов очищаются следующие данные:

```dart
Future<void> _clearLocalData() async {
  try {
    // Очищаем кэш валют
    await _currencyLocalStorage.clearCachedCurrencies();
    
    // Очищаем кэш курсов валют
    await _currencyLocalStorage.clearCachedExchangeRates();
    
    // Очищаем историю конвертаций
    await _currencyLocalStorage.clearHistory();
    
    print('Local data cleared due to rate source change');
  } catch (e) {
    print('Error clearing local data: $e');
  }
}
```

## Очищаемые данные

### 1. Кэш валют (`clearCachedCurrencies()`)
- Список всех валют
- Символы и флаги валют
- Названия валют

### 2. Кэш курсов валют (`clearCachedExchangeRates()`)
- Исторические курсы валют
- Кэшированные курсы для быстрого доступа

### 3. История конвертаций (`clearHistory()`)
- Все сохраненные операции конвертации
- Результаты конвертаций
- Временные метки операций

## Новые методы в CurrencyLocalStorage

### `clearCachedCurrencies()`
```dart
Future<void> clearCachedCurrencies() async {
  await _isarService.isar.writeTxn(() async {
    await _isarService.isar.isarCurrencys.clear();
  });
}
```

### `clearCachedExchangeRates()`
```dart
Future<void> clearCachedExchangeRates() async {
  await _isarService.isar.writeTxn(() async {
    await _isarService.isar.isarExchangeRates.clear();
  });
}
```

### `clearAllData()`
```dart
Future<void> clearAllData() async {
  await _isarService.isar.writeTxn(() async {
    await _isarService.isar.isarCurrencys.clear();
    await _isarService.isar.isarExchangeRates.clear();
    await _isarService.isar.isarConversionResults.clear();
  });
}
```

## Использование

### Обновление настроек с автоматическим сбросом
```dart
// Изменение источника курсов
await settingsRepository.updateSettings(
  settings.copyWith(rateSource: RateSource.centralBank)
);

// При этом автоматически очистятся все локальные данные
```

### Обычное сохранение настроек (без сброса)
```dart
// Изменение других настроек без сброса данных
await settingsRepository.saveSettings(
  settings.copyWith(clearPeriod: ClearPeriod.oneWeek)
);
```

## Преимущества

1. **Корректность данных**: Исключает использование устаревших данных от предыдущего источника
2. **Автоматичность**: Не требует ручного вмешательства пользователя
3. **Безопасность**: Обработка ошибок при очистке данных
4. **Селективность**: Сброс происходит только при изменении источника курсов
5. **Производительность**: Минимальное влияние на производительность

## Обработка ошибок

Система включает обработку ошибок при очистке данных:

- Ошибки логируются, но не прерывают выполнение
- Пользователь получает уведомление о смене источника
- Приложение продолжает работать даже при ошибках очистки

## Логирование

Для отладки включено логирование:

```dart
// Успешная очистка
print('Local data cleared due to rate source change');

// Ошибка очистки
print('Error clearing local data: $e');
```

## Тестирование

Для тестирования функциональности:

1. Установите один источник курсов
2. Загрузите данные (валюты, курсы, выполните конвертации)
3. Смените источник курсов
4. Проверьте, что все локальные данные очищены
5. Убедитесь, что новые данные загружаются от нового источника
