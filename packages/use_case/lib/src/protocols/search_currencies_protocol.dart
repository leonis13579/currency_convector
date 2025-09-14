import 'package:data/data.dart';

abstract class SearchCurrenciesProtocol {
  Future<List<Currency>> call(String query);
}
