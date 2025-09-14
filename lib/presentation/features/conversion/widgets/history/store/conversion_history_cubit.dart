import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:data/data.dart';
import 'package:currency_convector/core/di/injection.dart';
import 'package:use_case/use_case.dart';
import 'conversion_history_state.dart';

class ConversionHistoryCubit extends Cubit<ConversionHistoryState> {
  final GetConversionHistoryProtocol _getHistoryUseCase;
  final ClearHistoryProtocol _clearHistoryUseCase;

  ConversionHistoryCubit({
    GetConversionHistoryProtocol? getHistoryUseCase,
    ClearHistoryProtocol? clearHistoryUseCase,
  })  : _getHistoryUseCase = getHistoryUseCase ?? getIt<GetConversionHistoryProtocol>(),
        _clearHistoryUseCase = clearHistoryUseCase ?? getIt<ClearHistoryProtocol>(),
        super(const ConversionHistoryInitial());

  /// Инициализация и загрузка истории конвертаций
  Future<void> initialize() async {
    emit(const ConversionHistoryLoading());
    try {
      await _loadHistory();
    } catch (e) {
      emit(ConversionHistoryError('Ошибка инициализации: $e'));
    }
  }

  /// Загрузка истории конвертаций
  Future<void> _loadHistory() async {
    try {
      emit(ConversionHistoryLoading());
      final history = await _getHistoryUseCase();
      emit(ConversionHistoryLoaded(history: history));
    } catch (e) {
      emit(ConversionHistoryError('Ошибка загрузки истории: $e'));
    }
  }

  /// Обновление истории конвертаций
  Future<void> refreshHistory() async {
    if (state is ConversionHistoryLoaded) {
      await _loadHistory();
    }
  }

  /// Очистка истории конвертаций
  Future<void> clearHistory() async {
    try {
      emit(ConversionHistoryLoading());
      await _clearHistoryUseCase();
      emit(const ConversionHistoryLoaded(history: []));
    } catch (e) {
      emit(ConversionHistoryError('Ошибка очистки истории: $e'));
    }
  }

  /// Добавление новой конвертации в историю
  void addConversion(ConversionResult result) {
    if (state is ConversionHistoryLoaded) {
      final currentState = state as ConversionHistoryLoaded;
      final updatedHistory = [result, ...currentState.history];
      emit(ConversionHistoryLoaded(history: updatedHistory));
    }
  }
}
