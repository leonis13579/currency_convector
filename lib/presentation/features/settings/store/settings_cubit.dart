import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:data/data.dart';
import 'package:use_case/use_case.dart';
import 'package:currency_convector/core/services/settings_notification_service.dart';
import 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  final GetSettingsProtocol _getSettingsUseCase;
  final SaveSettingsProtocol _saveSettingsUseCase;
  final SettingsNotificationService _notificationService;

  SettingsCubit({
    GetSettingsProtocol? getSettingsUseCase,
    SaveSettingsProtocol? saveSettingsUseCase,
    SettingsNotificationService? notificationService,
  })  : _getSettingsUseCase = getSettingsUseCase ?? GetIt.instance<GetSettingsProtocol>(),
        _saveSettingsUseCase = saveSettingsUseCase ?? GetIt.instance<SaveSettingsProtocol>(),
        _notificationService = notificationService ?? SettingsNotificationService(),
        super(const SettingsInitial());

  Future<void> initialize() async {
    emit(const SettingsLoading());
    try {
      await _loadSettings();
    } catch (e) {
      emit(SettingsError('Ошибка инициализации: $e'));
    }
  }

  Future<void> loadSettings() async {
    await initialize();
  }

  Future<void> _loadSettings() async {
    try {
      final settings = await _getSettingsUseCase();

      emit(SettingsLoaded(
        clearPeriod: settings.clearPeriod,
        rateSource: settings.rateSource,
      ));
    } catch (e) {
      emit(SettingsError('Ошибка загрузки настроек: $e'));
    }
  }

  Future<void> saveClearPeriod(ClearPeriod period) async {
    try {
      if (state is SettingsLoaded) {
        final currentState = state as SettingsLoaded;

        final newSettings = Settings(
          clearPeriod: period,
          rateSource: currentState.rateSource,
        );

        await _saveSettingsUseCase(newSettings);
        emit(currentState.copyWith(clearPeriod: period));

        // Уведомляем другие кубиты об изменении периода очистки
        _notificationService.notifySettingsChanged(SettingsChangeType.clearPeriodChanged);
      }
    } catch (e) {
      emit(SettingsError('Ошибка сохранения периода очистки: $e'));
    }
  }

  Future<void> saveRateSource(RateSource source) async {
    try {
      if (state is SettingsLoaded) {
        final currentState = state as SettingsLoaded;

        final newSettings = Settings(
          clearPeriod: currentState.clearPeriod,
          rateSource: source,
        );

        await _saveSettingsUseCase(newSettings);
        emit(currentState.copyWith(rateSource: source));

        // Уведомляем другие кубиты об изменении источника курсов
        _notificationService.notifySettingsChanged(SettingsChangeType.rateSourceChanged);
      }
    } catch (e) {
      emit(SettingsError('Ошибка сохранения источника курсов: $e'));
    }
  }
}
