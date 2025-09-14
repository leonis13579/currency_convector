import 'package:data/data.dart';
import 'package:injectable/injectable.dart';
import 'package:use_case/src/repositories/settings_repository.dart';
import 'package:use_case/src/protocols/get_settings_protocol.dart';

@Injectable(as: GetSettingsProtocol)
class GetSettingsUseCase implements GetSettingsProtocol {
  final SettingsRepository _settingsRepository;

  GetSettingsUseCase(this._settingsRepository);

  @override
  Future<Settings> call() async {
    return await _settingsRepository.getSettings();
  }
}
