import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:data/data.dart';
import 'package:currency_convector/core/di/injection.dart';
import 'package:currency_convector/core/services/settings_notification_service.dart';
import 'package:use_case/use_case.dart';
import 'conversion_state.dart';
import 'package:collection/collection.dart';
import 'dart:async';

class ConversionCubit extends Cubit<ConversionState> {
  final SettingsNotificationService _notificationService;
  StreamSubscription<SettingsChangeType>? _settingsSubscription;

  ConversionCubit({SettingsNotificationService? notificationService})
      : _notificationService = notificationService ?? SettingsNotificationService(),
        super(const ConversionInitial()) {
    _setupSettingsListener();
  }

  void _setupSettingsListener() {
    _settingsSubscription = _notificationService.settingsChanges.listen((changeType) {
      switch (changeType) {
        case SettingsChangeType.clearPeriodChanged:
        case SettingsChangeType.rateSourceChanged:
          onSettingsChanged();
          break;
      }
    });
  }

  Future<void> initialize() async {
    emit(const ConversionLoading());
    try {
      await _loadCurrencies();
      await _loadConversionHistory();
    } catch (e) {
      emit(ConversionError('Ошибка инициализации: $e'));
    }
  }

  Future<void> _loadCurrencies() async {
    try {
      final getCurrenciesUseCase = getIt<GetCurrenciesProtocol>();
      final currencies = await getCurrenciesUseCase();
      Currency? fromCurrency;
      Currency? toCurrency;

      if (currencies.isNotEmpty) {
        // Получаем настройки для определения источника данных
        final settingsRepository = getIt<SettingsRepository>();
        final settings = await settingsRepository.getSettings();

        if (settings.rateSource == RateSource.centralBank) {
          // Если источник ЦБР, устанавливаем рубль как базовую валюту
          fromCurrency = currencies.firstWhereOrNull((c) => c.code == 'RUB');
          toCurrency = currencies.firstWhere(
            (c) => c.code == 'USD',
            orElse: () => currencies.first,
          );
        } else {
          // Для других источников используем стандартные валюты
          fromCurrency = currencies.firstWhere(
            (c) => c.code == 'USD',
            orElse: () => currencies.first,
          );
          toCurrency = currencies.firstWhere(
            (c) => c.code == 'EUR',
            orElse: () => currencies.first,
          );
        }
      }

      emit(ConversionLoaded(
        currencies: currencies,
        fromCurrency: fromCurrency,
        toCurrency: toCurrency,
        conversionHistory: state is ConversionLoaded ? (state as ConversionLoaded).conversionHistory : [],
        amount: state is ConversionLoaded ? (state as ConversionLoaded).amount : '',
      ));
    } catch (e) {
      emit(ConversionError('Ошибка загрузки валют: $e'));
    }
  }

  Future<void> _loadConversionHistory() async {
    try {
      final getConversionHistoryUseCase = getIt<GetConversionHistoryProtocol>();
      final history = await getConversionHistoryUseCase();

      if (state is ConversionLoaded) {
        final currentState = state as ConversionLoaded;
        emit(currentState.copyWith(conversionHistory: history));
      }
    } catch (e) {
      emit(ConversionError('Ошибка загрузки истории: $e'));
    }
  }

  void updateAmount(String amount) {
    if (state is ConversionLoaded) {
      final currentState = state as ConversionLoaded;
      emit(currentState.copyWith(amount: amount));
      _convertCurrency(amount);
    }
  }

  Future<void> _convertCurrency(String amount) async {
    if (state is! ConversionLoaded) return;

    final currentState = state as ConversionLoaded;
    if (currentState.fromCurrency == null || currentState.toCurrency == null) return;

    final amountValue = double.tryParse(amount);
    if (amountValue == null || amountValue <= 0) {
      emit(currentState.copyWith(conversionResult: null));
      return;
    }

    try {
      emit(ConversionLoading());

      final convertCurrencyUseCase = getIt<ConvertCurrencyProtocol>();
      final result = await convertCurrencyUseCase(
        currentState.fromCurrency!,
        currentState.toCurrency!,
        amountValue,
      );

      emit(currentState.copyWith(conversionResult: result));
    } catch (e) {
      emit(ConversionError('Ошибка конвертации: $e'));
    }
  }

  void setFromCurrency(Currency? currency) {
    if (state is ConversionLoaded) {
      final currentState = state as ConversionLoaded;
      emit(currentState.copyWith(fromCurrency: currency));
      _convertCurrency(currentState.amount);
    }
  }

  void setToCurrency(Currency? currency) {
    if (state is ConversionLoaded) {
      final currentState = state as ConversionLoaded;
      emit(currentState.copyWith(toCurrency: currency));
      _convertCurrency(currentState.amount);
    }
  }

  void swapCurrencies() {
    if (state is ConversionLoaded) {
      final currentState = state as ConversionLoaded;
      emit(currentState.copyWith(
        fromCurrency: currentState.toCurrency,
        toCurrency: currentState.fromCurrency,
      ));
      _convertCurrency(currentState.amount);
    }
  }

  Future<void> clearHistory() async {
    try {
      final clearHistoryUseCase = getIt<ClearHistoryProtocol>();
      await clearHistoryUseCase();
      await _loadConversionHistory();
    } catch (e) {
      emit(ConversionError('Ошибка очистки истории: $e'));
    }
  }

  /// Обновление настроек и перезагрузка данных при смене источника
  Future<void> onSettingsChanged() async {
    if (state is ConversionLoaded) {
      await _loadCurrencies();
    }
  }

  @override
  Future<void> close() {
    _settingsSubscription?.cancel();
    return super.close();
  }
}
