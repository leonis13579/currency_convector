# CBR API Package

Пакет для работы с API Центрального банка России (ЦБР) для получения курсов валют.

## Возможности

- Получение текущих курсов валют
- Получение курсов валют на определенную дату
- Получение списка всех доступных валют
- Получение курса конкретной валюты
- Конвертация валют через рубли

## API Endpoints

Использует официальный API ЦБР: `https://www.cbr-xml-daily.ru`

### Основные методы:

- `getExchangeRates()` - текущие курсы всех валют
- `getExchangeRatesByDate(DateTime date)` - курсы на определенную дату
- `getCurrencies()` - список всех валют
- `getCurrencyRate(String currencyCode)` - курс конкретной валюты
- `convertCurrency()` - конвертация валют

## Использование

```dart
// Получение сервиса через DI
final cbrService = getIt<CbrApiService>();

// Получение текущих курсов
final rates = await cbrService.getExchangeRates();

// Конвертация валют
final convertedAmount = await cbrService.convertCurrency(
  fromCurrency: 'USD',
  toCurrency: 'EUR',
  amount: 100.0,
);
```

## Зависимости

- `http` - для HTTP запросов
- `injectable` - для Dependency Injection
- `flutter_dotenv` - для переменных окружения
- `equatable` - для сравнения объектов
