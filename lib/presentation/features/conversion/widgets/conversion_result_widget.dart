import 'package:flutter/material.dart';
import 'package:data/data.dart';

class ConversionResultWidget extends StatelessWidget {
  final ConversionResult result;

  const ConversionResultWidget({
    super.key,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Результат конвертации',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${result.amount.toStringAsFixed(2)} ${result.fromCurrency.code}'),
                const Icon(Icons.arrow_forward),
                Text('${result.convertedAmount.toStringAsFixed(2)} ${result.toCurrency.code}'),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Курс: 1 ${result.fromCurrency.code} = ${result.rate.toStringAsFixed(4)} ${result.toCurrency.code}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Время: ${_formatDateTime(result.timestamp)}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day.toString().padLeft(2, '0')}.${dateTime.month.toString().padLeft(2, '0')}.${dateTime.year} ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }
}
