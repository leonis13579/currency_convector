import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:data/data.dart';
import 'package:currency_convector/core/di/injection.dart';
import 'package:currency_convector/core/services/settings_notification_service.dart';
import 'package:use_case/use_case.dart';
import 'rates_state.dart';
import 'package:collection/collection.dart';
import 'dart:async';

class RatesCubit extends Cubit<RatesState> {
  final SettingsNotificationService _notificationService;
  StreamSubscription<SettingsChangeType>? _settingsSubscription;

  RatesCubit({SettingsNotificationService? notificationService})
      : _notificationService = notificationService ?? SettingsNotificationService(),
        super(const RatesInitial()) {
    _setupSettingsListener();
  }

  void _setupSettingsListener() {
    _settingsSubscription = _notificationService.settingsChanges.listen((changeType) async {
      if (state is RatesLoaded) {
        await _loadCurrencies();
      }
    });
  }

  Future<void> initialize() async {
    emit(const RatesLoading());
    try {
      await _loadCurrencies();
    } catch (e) {
      emit(RatesError('Ошибка инициализации: $e'));
    }
  }

  Future<void> _loadCurrencies() async {
    try {
      final currencies = await getIt<GetCurrenciesProtocol>().call();
      Currency? selectedCurrency;

      if (currencies.isNotEmpty) {
        // Получаем настройки для определения источника данных
        final settingsRepository = getIt<SettingsRepository>();
        final settings = await settingsRepository.getSettings();

        // Если источник ЦБР, всегда выбираем рубль
        if (settings.rateSource == RateSource.centralBank) {
          selectedCurrency = currencies.firstWhereOrNull((c) => c.code == 'RUB');
        } else {
          // Для других источников выбираем первую доступную валюту
          selectedCurrency = currencies.first;
        }
      }

      emit(RatesLoaded(
        currencies: currencies,
        selectedCurrency: selectedCurrency,
        exchangeRates: state is RatesLoaded ? (state as RatesLoaded).exchangeRates : [],
      ));

      if (selectedCurrency != null) {
        await _loadExchangeRates(selectedCurrency);
      }
    } catch (e) {
      emit(RatesError('Ошибка загрузки валют: $e'));
    }
  }

  Future<void> _loadExchangeRates(Currency currency) async {
    try {
      // Загружаем курсы к остальным валютам
      if (state is RatesLoaded) {
        final currentState = state as RatesLoaded;
        final selectedCurrency = currentState.selectedCurrency;

        if (selectedCurrency != null) {
          try {
            emit(currentState.copyWith(exchangeRates: await getIt<GetExchangeRateProtocol>().call(selectedCurrency)));
          } catch (e) {
            // Пропускаем валюты, для которых не удалось получить курс
            debugPrint('Не удалось загрузить курс ${currency.code}: $e');
          }
        }
      }
    } catch (e) {
      emit(RatesError('Ошибка загрузки курсов: $e'));
    }
  }

  Future<void> onCurrencyChanged(Currency? currency) async {
    if (currency == null) return;

    if (state is RatesLoaded) {
      final currentState = state as RatesLoaded;
      emit(currentState.copyWith(selectedCurrency: currency));
      await _loadExchangeRates(currency);
    }
  }

  @override
  Future<void> close() {
    _settingsSubscription?.cancel();
    return super.close();
  }
}
