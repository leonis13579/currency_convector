import 'package:currency_convector/presentation/features/rates/dialog/store/rate_history_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:data/data.dart';
import 'package:currency_convector/core/di/injection.dart';
import 'package:use_case/use_case.dart';

class RateHistoryCubit extends Cubit<RateHistoryState> {
  RateHistoryCubit() : super(const RateHistoryInitial());

  /// Загрузка истории курса для пары валют
  Future<void> initialize(Currency fromCurrency, Currency toCurrency) async {
    emit(const RateHistoryLoading());

    try {
      final history = await getIt<GetExchangeRateHistoryProtocol>().call(
        fromCurrency,
        toCurrency,
      );

      // Преобразуем Map<DateTime, ExchangeRate> в List<ExchangeRate>

      emit(RateHistoryLoaded(
        fromCurrency: fromCurrency,
        toCurrency: toCurrency,
        history: history,
      ));
    } catch (e) {
      emit(RateHistoryError('Ошибка загрузки истории курса: $e'));
    }
  }

  /// Обновление истории курса
  Future<void> refreshHistory() async {
    if (state is RateHistoryLoaded) {
      final currentState = state as RateHistoryLoaded;
      await initialize(currentState.fromCurrency, currentState.toCurrency);
    }
  }
}
