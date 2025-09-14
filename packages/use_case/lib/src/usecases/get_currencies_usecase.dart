import 'package:data/data.dart';
import 'package:injectable/injectable.dart';
import 'package:use_case/src/repositories/currency_repository.dart';
import 'package:use_case/src/protocols/get_currencies_protocol.dart';

@Injectable(as: GetCurrenciesProtocol)
class GetCurrenciesUseCase implements GetCurrenciesProtocol {
  final CurrencyRepository _currencyRepository;

  GetCurrenciesUseCase(this._currencyRepository);

  @override
  Future<List<Currency>> call() async {
    return await _currencyRepository.getAllCurrencies();
  }
}
