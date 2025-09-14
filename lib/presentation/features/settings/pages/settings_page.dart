import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:currency_convector/presentation/features/settings/store/settings_cubit.dart';
import 'package:currency_convector/presentation/features/settings/store/settings_state.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  void _showSuccessSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Настройки'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: BlocConsumer<SettingsCubit, SettingsState>(
        listener: (context, state) {
          if (state is SettingsError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is SettingsLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is SettingsError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(state.message),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context.read<SettingsCubit>().initialize(),
                    child: const Text('Повторить'),
                  ),
                ],
              ),
            );
          }

          if (state is SettingsLoaded) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Настройка срока очищения хранилища
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Очистка истории конвертаций',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Автоматически очищать историю конвертаций',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 16),
                          DropdownButtonFormField<ClearPeriod>(
                            value: state.clearPeriod,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              labelText: 'Период очистки',
                            ),
                            items: ClearPeriod.values.map((period) {
                              return DropdownMenuItem<ClearPeriod>(
                                value: period,
                                child: Text(period.displayName),
                              );
                            }).toList(),
                            onChanged: (value) {
                              if (value != null) {
                                context.read<SettingsCubit>().saveClearPeriod(value);
                                _showSuccessSnackBar(context, 'Настройка сохранена');
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Настройка источника курсов валют
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Источник курсов валют',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Выберите источник для получения актуальных курсов валют',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 16),
                          DropdownButtonFormField<RateSource>(
                            value: state.rateSource,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              labelText: 'Источник курсов',
                            ),
                            items: RateSource.values.map((source) {
                              return DropdownMenuItem<RateSource>(
                                value: source,
                                child: Text(source.displayName),
                              );
                            }).toList(),
                            onChanged: (value) {
                              if (value != null) {
                                context.read<SettingsCubit>().saveRateSource(value);
                                _showSuccessSnackBar(context, 'Настройка сохранена');
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Информация о приложении
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'О приложении',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Конвертер валют v1.0.0',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Получайте актуальные курсы валют и конвертируйте их в режиме реального времени',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
