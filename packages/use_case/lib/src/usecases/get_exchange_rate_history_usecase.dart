import 'package:data/data.dart';
import 'package:injectable/injectable.dart';
import 'package:use_case/src/protocols/get_exchange_rate_history_protocol.dart';
import 'package:use_case/src/repositories/exchange_rate_repository.dart';

@Injectable(as: GetExchangeRateHistoryProtocol)
class GetExchangeRateHistoryUseCase implements GetExchangeRateHistoryProtocol {
  final ExchangeRateRepository _exchangeRateRepository;

  GetExchangeRateHistoryUseCase(this._exchangeRateRepository);

  @override
  Future<Map<DateTime, ExchangeRate>> call(Currency fromCurrency, Currency toCurrency) async {
    final now = DateTime.now();
    final weekAgo = now.subtract(const Duration(days: 7));

    return await _exchangeRateRepository.getHistoricalRates(fromCurrency, toCurrency, weekAgo, now);
  }
}
