import 'package:injectable/injectable.dart';
import 'package:use_case/src/repositories/conversion_repository.dart';
import 'package:use_case/src/protocols/clear_history_protocol.dart';

@Injectable(as: ClearHistoryProtocol)
class ClearHistoryUseCase implements ClearHistoryProtocol {
  final ConversionRepository _conversionRepository;

  ClearHistoryUseCase(this._conversionRepository);

  @override
  Future<void> call() async {
    await _conversionRepository.clearHistory();
  }
}
