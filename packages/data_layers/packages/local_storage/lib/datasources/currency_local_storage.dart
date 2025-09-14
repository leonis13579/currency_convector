import 'package:injectable/injectable.dart';
import 'package:data/data.dart';
import 'package:isar/isar.dart';
import 'package:local_storage/models/isar_conversion_result.dart';
import 'package:local_storage/models/isar_currency.dart';
import 'package:local_storage/services/isar_service.dart';

@injectable
class CurrencyLocalStorage {
  final IsarService _isarService;

  CurrencyLocalStorage(this._isarService);

  Future<List<Currency>> getCachedCurrencies() async {
    final isarCurrencies = await _isarService.isar.isarCurrencys.where().findAll();

    return isarCurrencies
        .map((isarCurrency) => Currency(
              code: isarCurrency.code,
              name: isarCurrency.name,
            ))
        .toList();
  }

  Future<void> cacheCurrencies(List<Currency> currencies) async {
    // Очищаем старые данные
    await _isarService.isar.writeTxn(() async {
      await _isarService.isar.isarCurrencys.clear();
    });

    // Сохраняем новые данные
    final isarCurrencies = currencies
        .map(
          (currency) => IsarCurrency()
            ..code = currency.code
            ..name = currency.name
            ..cbrId = currency.cbrId,
        )
        .toList();

    await _isarService.isar.writeTxn(() async {
      await _isarService.isar.isarCurrencys.putAllByCode(isarCurrencies);
    });
  }

  Future<List<ConversionResult>> getConversionHistory() async {
    final isarResults = await _isarService.isar.isarConversionResults.where().sortByTimestampDesc().findAll();

    return await Future.wait(
      isarResults.map(
        (isarResult) async {
          await isarResult.fromCurrency.load();
          await isarResult.toCurrency.load();

          return ConversionResult(
            fromCurrency: isarResult.fromCurrency.value!.toCurrency(),
            toCurrency: isarResult.toCurrency.value!.toCurrency(),
            amount: isarResult.amount,
            convertedAmount: isarResult.result,
            rate: isarResult.rate,
            timestamp: isarResult.timestamp,
          );
        },
      ),
    );
  }

  Future<void> saveConversion(ConversionResult result) async {
    final isarFromCurrency =
        await _isarService.isar.isarCurrencys.where().filter().codeEqualTo(result.fromCurrency.code).findFirst();
    final isarToCurrency =
        await _isarService.isar.isarCurrencys.where().filter().codeEqualTo(result.toCurrency.code).findFirst();

    final isarResult = IsarConversionResult()
      ..fromCurrency.value = isarFromCurrency
      ..toCurrency.value = isarToCurrency
      ..amount = result.amount
      ..result = result.convertedAmount
      ..rate = result.rate
      ..timestamp = result.timestamp;

    await _isarService.isar.writeTxn(() async {
      await _isarService.isar.isarConversionResults.put(isarResult);

      await isarResult.fromCurrency.save();
      await isarResult.toCurrency.save();
    });
  }

  /// Очистка истории конвертаций
  Future<void> clearHistory() async {
    await _isarService.isar.writeTxn(() async {
      await _isarService.isar.isarConversionResults.clear();
    });
  }

  /// Полная очистка всех локальных данных
  Future<void> clearAllData() async {
    await _isarService.isar.writeTxn(() async {
      await _isarService.isar.isarCurrencys.clear();
      await _isarService.isar.isarConversionResults.clear();
    });
  }
}
