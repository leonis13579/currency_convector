import 'package:data/data.dart';

abstract class GetSettingsProtocol {
  Future<Settings> call();
}
