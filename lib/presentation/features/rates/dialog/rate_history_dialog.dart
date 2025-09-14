import 'package:currency_convector/presentation/features/rates/dialog/widget/rate_history_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:data/data.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:currency_convector/presentation/features/rates/dialog/store/rate_history_cubit.dart';
import 'package:currency_convector/presentation/features/rates/dialog/store/rate_history_state.dart';

class RateHistoryDialog extends StatelessWidget {
  final Currency fromCurrency;
  final Currency toCurrency;

  const RateHistoryDialog({
    super.key,
    required this.fromCurrency,
    required this.toCurrency,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RateHistoryCubit()..initialize(fromCurrency, toCurrency),
      child: Dialog(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.9,
          height: MediaQuery.of(context).size.height * 0.7,
          padding: const EdgeInsets.all(16),
          child: BlocBuilder<RateHistoryCubit, RateHistoryState>(
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Заголовок
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'История курса ${fromCurrency.code}/${toCurrency.code}',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Информация о периоде
                  Text(
                    'Последние 7 дней',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 16),

                  // График или сообщение об отсутствии данных
                  Expanded(
                    child: _buildContent(context, state),
                  ),

                  const SizedBox(height: 16),

                  // Кнопки управления
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (state is RateHistoryLoaded)
                        TextButton.icon(
                          onPressed: () => context.read<RateHistoryCubit>().refreshHistory(),
                          icon: const Icon(Icons.refresh),
                          label: const Text('Обновить'),
                        )
                      else
                        const SizedBox.shrink(),
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Закрыть'),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, RateHistoryState state) {
    if (state is RateHistoryLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(
              'Загрузка данных...',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      );
    }

    if (state is RateHistoryError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              state.message,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.error,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () => context.read<RateHistoryCubit>().refreshHistory(),
              icon: const Icon(Icons.refresh),
              label: const Text('Повторить'),
            ),
          ],
        ),
      );
    }

    if (state is RateHistoryLoaded) {
      return RateHistoryChart(
        history: state.history,
        fromCurrency: state.fromCurrency,
        toCurrency: state.toCurrency,
      );
    }

    return const SizedBox.shrink();
  }
}
