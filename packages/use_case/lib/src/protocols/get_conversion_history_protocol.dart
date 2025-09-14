import 'package:data/data.dart';

abstract class GetConversionHistoryProtocol {
  Future<List<ConversionResult>> call();
}
