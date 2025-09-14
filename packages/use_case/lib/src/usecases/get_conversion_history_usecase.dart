import 'package:data/data.dart';
import 'package:injectable/injectable.dart';
import 'package:use_case/src/repositories/conversion_repository.dart';
import 'package:use_case/src/protocols/get_conversion_history_protocol.dart';

@Injectable(as: GetConversionHistoryProtocol)
class GetConversionHistoryUseCase implements GetConversionHistoryProtocol {
  final ConversionRepository _conversionRepository;

  GetConversionHistoryUseCase(this._conversionRepository);

  @override
  Future<List<ConversionResult>> call() async {
    return await _conversionRepository.getConversionHistory();
  }
}
