# Переключение API источников курсов валют

## Обзор

Система поддерживает динамическое переключение между различными API источниками курсов валют на уровне репозиториев в зависимости от настройки `RateSource`.

## Поддерживаемые источники

### 1. Exchange Rate API
- **Тип**: `RateSource.exchangerate`
- **Особенности**: Международный API с широким выбором валют
- **Базовая валюта**: Любая поддерживаемая валюта
- **Ограничения**: 1000 запросов в месяц (бесплатный план)

### 2. Центральный Банк РФ (CBR)
- **Тип**: `RateSource.centralBank`
- **Особенности**: Бесплатный, официальный источник ЦБР
- **Базовая валюта**: Только российские рубли (RUB)
- **Ограничения**: Нет ограничений

## Архитектура

### Абстрактный интерфейс ApiService

```dart
abstract class ApiService {
  Future<List<Map<String, dynamic>>> getCurrencies();
  Future<Map<String, dynamic>> getExchangeRates(String baseCurrency);
  Future<Map<String, dynamic>> getHistoricalRates(String baseCurrency, DateTime date);
  Future<double> convertCurrency({required String fromCurrency, required String toCurrency, required double amount});
}
```

### API Sources

Каждый API источник имеет свой source класс, который реализует общий интерфейс:

- **ExchangerateApiSource** - источник для Exchange Rate API
- **CbrApiSource** - источник для API Центрального банка РФ

### Фабрика API сервисов

```dart
@injectable
class ApiServiceFactory {
  ApiService getApiService(RateSource rateSource) {
    switch (rateSource) {
      case RateSource.exchangerate:
        return _exchangerateSource;
      case RateSource.centralBank:
        return _cbrSource;
      case RateSource.sberbank:
        return _cbrSource; // Fallback
    }
  }
}
```

## Использование в репозиториях

Все репозитории теперь получают API сервис через фабрику:

```dart
@override
Future<List<Currency>> getAllCurrencies() async {
  // Получаем настройки для выбора API
  final settings = await _settingsRepository.getSettings();
  final apiService = _apiServiceFactory.getApiService(settings.rateSource);
  
  // Используем выбранный API сервис
  final currenciesData = await apiService.getCurrencies();
  // ...
}
```

## Настройка источника

Пользователь может изменить источник курсов валют в настройках приложения:

```dart
// Изменение источника на CBR
await settingsRepository.updateSettings(
  settings.copyWith(rateSource: RateSource.centralBank)
);

// Изменение источника на Exchange Rate API
await settingsRepository.updateSettings(
  settings.copyWith(rateSource: RateSource.exchangerate)
);
```

## Преимущества архитектуры

1. **Гибкость**: Легкое добавление новых API источников
2. **Единообразие**: Все API используют общий интерфейс
3. **Переключение**: Динамическое изменение источника без перезапуска
4. **Fallback**: Автоматический fallback при ошибках
5. **Тестируемость**: Легкое мокирование для тестов

## Добавление нового API источника

1. Создать новый API сервис в соответствующем пакете
2. Создать source класс, реализующий `ApiService`
3. Добавить новый `RateSource` в enum
4. Обновить `ApiServiceFactory`
5. Зарегистрировать в DI контейнере пакета

## Обработка ошибок

Система автоматически обрабатывает ошибки API:

- При ошибке загрузки из сети возвращаются кэшированные данные
- При недоступности API происходит fallback на другой источник
- Пользователь получает уведомления об ошибках через UI

## Кэширование

Все API источники используют единую систему кэширования:

- Курсы валют кэшируются локально
- При ошибке сети используются кэшированные данные
- Кэш обновляется при успешном запросе к API
