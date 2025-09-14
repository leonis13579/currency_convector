import 'package:data/data.dart';
import 'package:injectable/injectable.dart';
import 'package:use_case/src/repositories/conversion_repository.dart';
import 'package:use_case/src/protocols/convert_currency_protocol.dart';

@Injectable(as: ConvertCurrencyProtocol)
class ConvertCurrencyUseCase implements ConvertCurrencyProtocol {
  final ConversionRepository _conversionRepository;

  ConvertCurrencyUseCase(this._conversionRepository);

  @override
  Future<ConversionResult> call(
    Currency fromCurrency,
    Currency toCurrency,
    double amount,
  ) async {
    if (amount <= 0) {
      throw ArgumentError('Amount must be greater than 0');
    }

    if (fromCurrency == toCurrency) {
      return ConversionResult(
        fromCurrency: fromCurrency,
        toCurrency: toCurrency,
        amount: amount,
        convertedAmount: amount,
        rate: 1.0,
        timestamp: DateTime.now(),
      );
    }

    final result = await _conversionRepository.convertCurrency(
      fromCurrency,
      toCurrency,
      amount,
    );

    await _conversionRepository.saveConversion(result);
    return result;
  }
}
