import 'package:data/data.dart';

abstract class SaveSettingsProtocol {
  Future<void> call(Settings settings);
}
