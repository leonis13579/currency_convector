import 'package:data/data.dart';

abstract class GetCurrenciesProtocol {
  Future<List<Currency>> call();
}
