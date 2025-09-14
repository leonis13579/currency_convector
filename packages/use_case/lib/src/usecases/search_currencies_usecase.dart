import 'package:data/data.dart';
import 'package:injectable/injectable.dart';
import 'package:use_case/src/repositories/currency_repository.dart';
import 'package:use_case/src/protocols/search_currencies_protocol.dart';

@Injectable(as: SearchCurrenciesProtocol)
class SearchCurrenciesUseCase implements SearchCurrenciesProtocol {
  final CurrencyRepository _currencyRepository;

  SearchCurrenciesUseCase(this._currencyRepository);

  @override
  Future<List<Currency>> call(String query) async {
    if (query.isEmpty) {
      return await _currencyRepository.getAllCurrencies();
    }
    return await _currencyRepository.searchCurrencies(query);
  }
}
