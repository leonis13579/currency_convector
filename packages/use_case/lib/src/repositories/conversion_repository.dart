import 'package:data/data.dart';

abstract class ConversionRepository {
  Future<ConversionResult> convertCurrency(
    Currency fromCurrency,
    Currency toCurrency,
    double amount,
  );
  Future<List<ConversionResult>> getConversionHistory();
  Future<void> saveConversion(ConversionResult result);
  Future<void> clearHistory();
}
