import 'package:data/data.dart';

/// Абстрактный интерфейс для API сервисов курсов валют
abstract class ApiService {
  /// Получение списка всех валют
  Future<List<Currency>> getCurrencies();

  /// Получение курсов валют для базовой валюты
  Future<List<ExchangeRate>> getExchangeRates(Currency baseCurrency);

  /// Получение исторических курсов на определенную дату
  Future<Map<DateTime, ExchangeRate>> getHistoricalRates(
    Currency baseCurrency,
    Currency toCurrency,
    DateTime fromDate,
    DateTime toDate,
  );

  /// Конвертация валют
  Future<double> convertCurrency({
    required Currency fromCurrency,
    required Currency toCurrency,
    required double amount,
  });
}
