import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:currency_convector/presentation/shared/widgets/currency_dropdown.dart';
import 'package:currency_convector/presentation/features/rates/widgets/exchange_rates_list.dart';
import 'package:currency_convector/presentation/features/rates/dialog/rate_history_dialog.dart';
import 'package:currency_convector/presentation/features/rates/store/rates_cubit.dart';
import 'package:currency_convector/presentation/features/rates/store/rates_state.dart';
import 'package:currency_convector/presentation/features/settings/store/settings_cubit.dart';
import 'package:currency_convector/presentation/features/settings/store/settings_state.dart';
import 'package:data/data.dart';

class RatesPage extends StatelessWidget {
  const RatesPage({super.key});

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
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => RatesCubit()..initialize()),
        BlocProvider(create: (context) => SettingsCubit()..loadSettings()),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Курсы валют'),
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        ),
        body: BlocConsumer<RatesCubit, RatesState>(
          listener: (context, state) {
            if (state is RatesError) {
              _showErrorSnackBar(context, state.message);
            }
          },
          builder: (context, state) {
            if (state is RatesLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is RatesError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(state.message),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => context.read<RatesCubit>().initialize(),
                      child: const Text('Повторить'),
                    ),
                  ],
                ),
              );
            }

            if (state is RatesLoaded) {
              return BlocBuilder<SettingsCubit, SettingsState>(
                builder: (context, settingsState) {
                  final isCbrSource =
                      settingsState is SettingsLoaded && settingsState.rateSource == RateSource.centralBank;

                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Выбор валюты
                        CurrencyDropdown(
                          currencies: state.currencies,
                          selectedCurrency: state.selectedCurrency,
                          onCurrencySelected: (currency) {
                            context.read<RatesCubit>().onCurrencyChanged(currency);
                          },
                          label: 'Выберите валюту',
                          isDisabled: isCbrSource,
                          disabledReason: isCbrSource ? 'ЦБР поддерживает только рубли как базовую валюту' : null,
                        ),
                        const SizedBox(height: 24),

                        // Заголовок списка курсов
                        if (state.selectedCurrency != null)
                          Text(
                            'Курсы ${state.selectedCurrency!.code} к другим валютам',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        const SizedBox(height: 16),

                        // Список курсов
                        if (state.selectedCurrency != null)
                          Expanded(
                            child: ExchangeRatesList(
                              exchangeRates: state.exchangeRates,
                              onRateTap: (fromCurrency, toCurrency) {
                                _showRateHistoryDialog(
                                  context,
                                  fromCurrency,
                                  toCurrency,
                                );
                              },
                            ),
                          ),
                      ],
                    ),
                  );
                },
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  void _showRateHistoryDialog(BuildContext context, Currency fromCurrency, Currency toCurrency) {
    showDialog(
      context: context,
      builder: (context) => RateHistoryDialog(
        fromCurrency: fromCurrency,
        toCurrency: toCurrency,
      ),
    );
  }
}
