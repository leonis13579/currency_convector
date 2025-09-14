import 'package:isar/isar.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';
import 'package:local_storage/models/isar_currency.dart';
import 'package:local_storage/models/isar_exchange_rate.dart';
import 'package:local_storage/models/isar_conversion_result.dart';
import 'package:local_storage/models/isar_settings.dart';

@injectable
class IsarService {
  late Isar _isar;
  bool _isInitialized = false;

  @PostConstruct(preResolve: true)
  Future<void> initialize() async {
    if (_isInitialized) return;

    final directory = await getApplicationDocumentsDirectory();

    _isar = await Isar.open(
      [
        IsarCurrencySchema,
        IsarExchangeRateSchema,
        IsarConversionResultSchema,
        IsarSettingsSchema,
      ],
      directory: directory.path,
    );

    _isInitialized = true;
  }

  Isar get isar {
    if (!_isInitialized) {
      throw Exception('IsarService not initialized. Call initialize() first.');
    }
    return _isar;
  }

  Future<void> close() async {
    if (_isInitialized) {
      await _isar.close();
      _isInitialized = false;
    }
  }
}
