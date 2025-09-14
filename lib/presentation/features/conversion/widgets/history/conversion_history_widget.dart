import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:currency_convector/presentation/features/conversion/widgets/history/store/conversion_history_cubit.dart';
import 'package:currency_convector/presentation/features/conversion/widgets/history/store/conversion_history_state.dart';

class ConversionHistoryWidget extends StatelessWidget {
  const ConversionHistoryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ConversionHistoryCubit()..initialize(),
      child: Container(
        height: MediaQuery.of(context).size.height * 0.7,
        padding: const EdgeInsets.all(16.0),
        child: BlocBuilder<ConversionHistoryCubit, ConversionHistoryState>(
          builder: (ctx, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'История конвертаций',
                      style: Theme.of(ctx).textTheme.titleLarge,
                    ),
                    const Spacer(),
                    if (state is ConversionHistoryLoaded)
                      IconButton(
                        onPressed: () => ctx.read<ConversionHistoryCubit>().refreshHistory(),
                        icon: const Icon(Icons.refresh),
                        tooltip: 'Обновить',
                      ),
                    if (state is ConversionHistoryLoaded && state.history.isNotEmpty)
                      IconButton(
                        onPressed: () => _showClearDialog(ctx),
                        icon: const Icon(Icons.delete),
                        tooltip: 'Очистить',
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: _buildContent(ctx, state),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, ConversionHistoryState state) {
    if (state is ConversionHistoryLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Загрузка истории...'),
          ],
        ),
      );
    }

    if (state is ConversionHistoryError) {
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
              onPressed: () => context.read<ConversionHistoryCubit>().refreshHistory(),
              icon: const Icon(Icons.refresh),
              label: const Text('Повторить'),
            ),
          ],
        ),
      );
    }

    if (state is ConversionHistoryLoaded) {
      if (state.history.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.history,
                size: 64,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              const SizedBox(height: 16),
              Text(
                'История конвертаций пуста',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        itemCount: state.history.length,
        itemBuilder: (context, index) {
          final result = state.history[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 8.0),
            child: ListTile(
              title: Text(
                '${result.amount.toStringAsFixed(2)} ${result.fromCurrency.code} → ${result.convertedAmount.toStringAsFixed(2)} ${result.toCurrency.code}',
              ),
              subtitle: Text(
                'Курс: ${result.rate.toStringAsFixed(4)} | ${_formatDateTime(result.timestamp)}',
              ),
            ),
          );
        },
      );
    }

    return const SizedBox.shrink();
  }

  void _showClearDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Очистить историю'),
        content: const Text('Вы уверены, что хотите очистить всю историю конвертаций?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Отмена'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              context.read<ConversionHistoryCubit>().clearHistory();
            },
            child: const Text('Очистить'),
          ),
        ],
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day.toString().padLeft(2, '0')}.${dateTime.month.toString().padLeft(2, '0')}.${dateTime.year} ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }
}
