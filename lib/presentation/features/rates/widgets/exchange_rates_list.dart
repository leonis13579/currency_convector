import 'package:flutter/material.dart';
import 'package:data/data.dart';

class ExchangeRatesList extends StatelessWidget {
  final List<ExchangeRate> exchangeRates;
  final Function(Currency fromCurrency, Currency toCurrency) onRateTap;

  const ExchangeRatesList({
    super.key,
    required this.exchangeRates,
    required this.onRateTap,
  });

  @override
  Widget build(BuildContext context) {
    if (exchangeRates.isEmpty) {
      return const Center(
        child: Text(
          'Нет доступных курсов',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    return ListView.builder(
      itemCount: exchangeRates.length,
      itemBuilder: (context, index) {
        final rate = exchangeRates[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: Text(
                rate.toCurrency.code,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            title: Text(
              '${rate.fromCurrency.code}/${rate.toCurrency.code}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              'Курс: ${rate.rate.toStringAsFixed(4)}',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _formatTimestamp(rate.timestamp),
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.trending_up,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ],
            ),
            onTap: () => onRateTap(rate.fromCurrency, rate.toCurrency),
          ),
        );
      },
    );
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) {
      return 'только что';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}м назад';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}ч назад';
    } else {
      return '${difference.inDays}д назад';
    }
  }
}
