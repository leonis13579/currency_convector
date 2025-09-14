import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:currency_convector/presentation/shared/widgets/currency_dropdown.dart';
import 'package:currency_convector/presentation/features/conversion/widgets/conversion_result_widget.dart';
import 'package:currency_convector/presentation/features/conversion/widgets/history/conversion_history_widget.dart';
import 'package:currency_convector/presentation/features/conversion/store/conversion_cubit.dart';
import 'package:currency_convector/presentation/features/conversion/store/conversion_state.dart';
import 'package:currency_convector/presentation/features/settings/store/settings_cubit.dart';
import 'package:currency_convector/presentation/features/settings/store/settings_state.dart';
import 'package:data/data.dart';

class ConversionPage extends StatelessWidget {
  const ConversionPage({super.key});

  void _showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Конвертация валют'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          BlocBuilder<ConversionCubit, ConversionState>(
            builder: (context, state) {
              if (state is ConversionLoaded) {
                return IconButton(
                  icon: const Icon(Icons.history),
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) => const ConversionHistoryWidget(),
                    );
                  },
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: BlocConsumer<ConversionCubit, ConversionState>(
        listener: (context, state) {
          if (state is ConversionError) {
            _showErrorSnackBar(context, state.message);
          }
        },
        builder: (context, state) {
          if (state is ConversionLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ConversionError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(state.message),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context.read<ConversionCubit>().initialize(),
                    child: const Text('Повторить'),
                  ),
                ],
              ),
            );
          }

          if (state is ConversionLoaded) {
            return BlocBuilder<SettingsCubit, SettingsState>(
              builder: (context, settingsState) {
                final isCbrSource =
                    settingsState is SettingsLoaded && settingsState.rateSource == RateSource.centralBank;

                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Выбор валют
                      Row(
                        children: [
                          Expanded(
                            child: CurrencyDropdown(
                              currencies: state.currencies,
                              selectedCurrency: state.fromCurrency,
                              onCurrencySelected: (currency) {
                                context.read<ConversionCubit>().setFromCurrency(currency);
                              },
                              label: 'Из валюты',
                              isDisabled: isCbrSource,
                              disabledReason: isCbrSource ? 'ЦБР поддерживает только рубли как базовую валюту' : null,
                            ),
                          ),
                          const SizedBox(width: 16),
                          IconButton(
                            onPressed: isCbrSource
                                ? null
                                : () {
                                    context.read<ConversionCubit>().swapCurrencies();
                                  },
                            icon: const Icon(Icons.swap_horiz),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: CurrencyDropdown(
                              currencies: state.currencies,
                              selectedCurrency: state.toCurrency,
                              onCurrencySelected: (currency) {
                                context.read<ConversionCubit>().setToCurrency(currency);
                              },
                              label: 'В валюту',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Поле ввода суммы
                      TextField(
                        onSubmitted: (value) => context.read<ConversionCubit>().updateAmount(value),
                        decoration: const InputDecoration(
                          labelText: 'Сумма',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 16),

                      // Результат конвертации
                      if (state.conversionResult != null) ConversionResultWidget(result: state.conversionResult!),
                    ],
                  ),
                );
              },
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
