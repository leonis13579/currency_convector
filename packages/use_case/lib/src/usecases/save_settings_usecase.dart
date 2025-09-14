import 'package:data/data.dart';
import 'package:injectable/injectable.dart';
import 'package:use_case/src/repositories/settings_repository.dart';
import 'package:use_case/src/protocols/save_settings_protocol.dart';

@Injectable(as: SaveSettingsProtocol)
class SaveSettingsUseCase implements SaveSettingsProtocol {
  final SettingsRepository _settingsRepository;

  SaveSettingsUseCase(this._settingsRepository);

  @override
  Future<void> call(Settings settings) async {
    await _settingsRepository.updateSettings(settings);
  }
}
