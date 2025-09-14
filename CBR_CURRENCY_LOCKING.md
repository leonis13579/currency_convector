# Блокировка базовой валюты для ЦБР

## Обзор

При выборе источника данных "Центральный Банк" (CBR) исходная валюта автоматически устанавливается в рубль и блокируется для изменения, поскольку ЦБР API поддерживает только российские рубли как базовую валюту.

## Функциональность

### 1. Автоматическая установка рубля

При инициализации экранов курсов и конвертации система проверяет настройки источника данных:

```dart
// В RatesCubit и ConversionCubit
final settingsRepository = getIt<SettingsRepository>();
final settings = await settingsRepository.getSettings();

if (settings.rateSource == RateSource.centralBank) {
  // Автоматически выбираем рубль как базовую валюту
  selectedCurrency = currencies.firstWhere(
    (c) => c.code == 'RUB',
    orElse: () => currencies.first,
  );
}
```

### 2. Визуальная блокировка интерфейса

#### CurrencyDropdown с поддержкой блокировки
```dart
CurrencyDropdown(
  currencies: state.currencies,
  selectedCurrency: state.selectedCurrency,
  onCurrencySelected: (currency) { ... },
  label: 'Выберите валюту',
  isDisabled: isCbrSource,  // Блокировка при ЦБР
  disabledReason: isCbrSource ? 'ЦБР поддерживает только рубли как базовую валюту' : null,
)
```

#### Визуальные индикаторы блокировки:
- **Заполненный фон** - серый фон для заблокированного поля
- **Иконка замка** - справа от поля ввода
- **Информационная иконка** - с подсказкой о причине блокировки
- **Измененный текст подсказки** - "Заблокировано" вместо "Выберите валюту"

### 3. Блокировка функциональности

#### На экране курсов валют:
- Выбор базовой валюты заблокирован
- Автоматически устанавливается рубль
- Показывается подсказка о причине блокировки

#### На экране конвертации:
- Выбор валюты "Из" заблокирован (всегда рубль)
- Кнопка обмена валют заблокирована
- Выбор валюты "В" остается активным
- Показывается подсказка о причине блокировки

## Реализация

### 1. Обновленный CurrencyDropdown

```dart
class CurrencyDropdown extends StatelessWidget {
  final List<Currency> currencies;
  final Currency? selectedCurrency;
  final Function(Currency) onCurrencySelected;
  final String label;
  final bool isDisabled;           // Новый параметр
  final String? disabledReason;    // Новый параметр

  // Визуальные изменения:
  // - Заполненный фон при блокировке
  // - Иконка замка
  // - Информационная иконка с подсказкой
  // - Заблокированный onChanged
}
```

### 2. Интеграция с настройками

Экраны курсов и конвертации теперь используют `MultiBlocProvider` для доступа к настройкам:

```dart
MultiBlocProvider(
  providers: [
    BlocProvider(create: (context) => RatesCubit()..initialize()),
    BlocProvider(create: (context) => SettingsCubit()..loadSettings()),
  ],
  child: const _RatesPageView(),
)
```

### 3. Логика определения источника

```dart
BlocBuilder<SettingsCubit, SettingsState>(
  builder: (context, settingsState) {
    final isCbrSource = settingsState is SettingsLoaded && 
        settingsState.rateSource == RateSource.centralBank;
    
    return CurrencyDropdown(
      // ... параметры
      isDisabled: isCbrSource,
      disabledReason: isCbrSource ? 'ЦБР поддерживает только рубли как базовую валюту' : null,
    );
  },
)
```

## Пользовательский опыт

### 1. Интуитивность
- Пользователь сразу понимает, что поле заблокировано
- Подсказка объясняет причину блокировки
- Визуальные индикаторы четко показывают состояние

### 2. Информативность
- Tooltip с объяснением ограничений ЦБР API
- Консистентное поведение на всех экранах
- Автоматическая установка правильной валюты

### 3. Функциональность
- Пользователь может работать с другими валютами как целевыми
- Конвертация работает корректно через рубли
- История и другие функции остаются доступными

## Технические детали

### 1. Проверка источника данных
```dart
final isCbrSource = settingsState is SettingsLoaded && 
    settingsState.rateSource == RateSource.centralBank;
```

### 2. Автоматический выбор валюты
```dart
if (settings.rateSource == RateSource.centralBank) {
  selectedCurrency = currencies.firstWhere(
    (c) => c.code == 'RUB',
    orElse: () => currencies.first,
  );
}
```

### 3. Блокировка кнопки обмена
```dart
IconButton(
  onPressed: isCbrSource ? null : () {
    context.read<ConversionCubit>().swapCurrencies();
  },
  icon: const Icon(Icons.swap_horiz),
)
```

## Преимущества

1. **Соответствие API**: Соблюдение ограничений ЦБР API
2. **Пользовательский опыт**: Понятные визуальные индикаторы
3. **Предотвращение ошибок**: Невозможность выбрать неподдерживаемую валюту
4. **Информативность**: Объяснение причин ограничений
5. **Консистентность**: Единообразное поведение на всех экранах

## Тестирование

Для тестирования функциональности:

1. Установите источник данных "Центральный Банк"
2. Перейдите на экран курсов валют
3. Убедитесь, что поле выбора валюты заблокировано
4. Проверьте, что установлен рубль
5. Перейдите на экран конвертации
6. Убедитесь, что поле "Из валюты" заблокировано
7. Проверьте, что кнопка обмена валют неактивна
8. Убедитесь, что поле "В валюту" остается активным
