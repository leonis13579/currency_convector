import 'package:injectable/injectable.dart';
import 'package:data/data.dart';
import 'package:isar/isar.dart';
import 'package:local_storage/models/isar_conversion_result.dart';
import 'package:local_storage/models/isar_currency.dart';
import 'package:local_storage/models/isar_exchange_rate.dart';
import 'package:local_storage/services/isar_service.dart';

@injectable
class ExchangeLocalStorage {
  final IsarService _isarService;

  ExchangeLocalStorage(this._isarService);

  Future<List<ExchangeRate>> getCachedExchangeRates(Currency baseCurrency) async {
    final isarExchangeRates = await _isarService.isar.isarExchangeRates
        .filter()
        .fromCurrency((query) => query.codeEqualTo(baseCurrency.code))
        .findAll();

    return await Future.wait(
      isarExchangeRates.map(
        (isarExchangeRate) async {
          await isarExchangeRate.fromCurrency.load();
          await isarExchangeRate.toCurrency.load();

          return ExchangeRate(
            fromCurrency: isarExchangeRate.fromCurrency.value!.toCurrency(),
            toCurrency: isarExchangeRate.toCurrency.value!.toCurrency(),
            rate: isarExchangeRate.rate,
            timestamp: isarExchangeRate.timestamp,
          );
        },
      ),
    );
  }

  Future<void> cacheExchangeRates(List<ExchangeRate> exchangeRates) async {
    // Очищаем старые данные
    await _isarService.isar.writeTxn(() async {
      await _isarService.isar.isarExchangeRates.clear();
    });

    // Сохраняем новые данные
    final isarExchangeRates = await Future.wait(
      exchangeRates.map(
        (rate) async {
          final isarFromCurrency =
              await _isarService.isar.isarCurrencys.where().codeEqualTo(rate.fromCurrency.code).findFirst();
          final isarToCurrency =
              await _isarService.isar.isarCurrencys.where().codeEqualTo(rate.toCurrency.code).findFirst();

          return IsarExchangeRate()
            ..fromCurrency.value = isarFromCurrency
            ..toCurrency.value = isarToCurrency
            ..rate = rate.rate
            ..timestamp = rate.timestamp;
        },
      ),
    );

    await _isarService.isar.writeTxn(() async {
      await _isarService.isar.isarExchangeRates.putAll(isarExchangeRates);

      for (final isarExchangeRate in isarExchangeRates) {
        await isarExchangeRate.fromCurrency.save();
        await isarExchangeRate.toCurrency.save();
      }
    });
  }

  /// Полная очистка всех локальных данных
  Future<void> clearAllData() async {
    await _isarService.isar.writeTxn(() async {
      await _isarService.isar.isarExchangeRates.clear();
    });
  }
}
