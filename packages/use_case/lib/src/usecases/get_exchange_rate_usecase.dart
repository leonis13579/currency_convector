import 'package:data/data.dart';
import 'package:injectable/injectable.dart';
import 'package:use_case/src/repositories/exchange_rate_repository.dart';
import 'package:use_case/src/protocols/get_exchange_rate_protocol.dart';

@Injectable(as: GetExchangeRateProtocol)
class GetExchangeRateUseCase implements GetExchangeRateProtocol {
  final ExchangeRateRepository _exchangeRateRepository;

  GetExchangeRateUseCase(this._exchangeRateRepository);

  @override
  Future<List<ExchangeRate>> call(Currency fromCurrency) async {
    return await _exchangeRateRepository.getExchangeRates(fromCurrency);
  }
}
