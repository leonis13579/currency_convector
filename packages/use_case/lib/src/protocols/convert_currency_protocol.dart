import 'package:data/data.dart';

abstract class ConvertCurrencyProtocol {
  Future<ConversionResult> call(
    Currency fromCurrency,
    Currency toCurrency,
    double amount,
  );
}
