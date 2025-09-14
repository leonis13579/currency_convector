import 'package:flutter/material.dart';
import 'package:data/data.dart';

class CurrencyDropdown extends StatelessWidget {
  final List<Currency> currencies;
  final Currency? selectedCurrency;
  final Function(Currency) onCurrencySelected;
  final String label;
  final bool isDisabled;
  final String? disabledReason;

  const CurrencyDropdown({
    super.key,
    required this.currencies,
    required this.selectedCurrency,
    required this.onCurrencySelected,
    required this.label,
    this.isDisabled = false,
    this.disabledReason,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.labelMedium,
            ),
            if (isDisabled && disabledReason != null) ...[
              const SizedBox(width: 8),
              Tooltip(
                message: disabledReason!,
                child: Icon(
                  Icons.info_outline,
                  size: 16,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<Currency>(
          isExpanded: true,
          value: selectedCurrency,
          decoration: InputDecoration(
            border: const OutlineInputBorder(),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            filled: isDisabled,
            fillColor: isDisabled ? Theme.of(context).colorScheme.surfaceContainerHighest.withOpacity(0.5) : null,
            suffixIcon: isDisabled ? const Icon(Icons.lock) : null,
          ),
          hint: Text(isDisabled ? 'Заблокировано' : 'Выберите валюту'),
          items: currencies.map((currency) {
            return DropdownMenuItem<Currency>(
              value: currency,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(currency.code),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      currency.name,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
          onChanged: isDisabled
              ? null
              : (currency) {
                  if (currency != null) {
                    onCurrencySelected(currency);
                  }
                },
        ),
      ],
    );
  }
}
