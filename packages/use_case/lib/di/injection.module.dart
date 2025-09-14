//@GeneratedMicroModule;UseCasePackageModule;package:use_case/di/injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:injectable/injectable.dart' as _i526;
import 'package:use_case/src/protocols/clear_history_protocol.dart' as _i160;
import 'package:use_case/src/protocols/convert_currency_protocol.dart' as _i743;
import 'package:use_case/src/protocols/get_conversion_history_protocol.dart'
    as _i843;
import 'package:use_case/src/protocols/get_currencies_protocol.dart' as _i241;
import 'package:use_case/src/protocols/get_exchange_rate_history_protocol.dart'
    as _i466;
import 'package:use_case/src/protocols/get_exchange_rate_protocol.dart'
    as _i666;
import 'package:use_case/src/protocols/get_settings_protocol.dart' as _i872;
import 'package:use_case/src/protocols/save_settings_protocol.dart' as _i441;
import 'package:use_case/src/protocols/search_currencies_protocol.dart'
    as _i180;
import 'package:use_case/src/repositories/conversion_repository.dart' as _i346;
import 'package:use_case/src/repositories/currency_repository.dart' as _i611;
import 'package:use_case/src/repositories/exchange_rate_repository.dart'
    as _i284;
import 'package:use_case/src/repositories/settings_repository.dart' as _i805;
import 'package:use_case/src/usecases/clear_history_usecase.dart' as _i594;
import 'package:use_case/src/usecases/convert_currency_usecase.dart' as _i621;
import 'package:use_case/src/usecases/get_conversion_history_usecase.dart'
    as _i346;
import 'package:use_case/src/usecases/get_currencies_usecase.dart' as _i554;
import 'package:use_case/src/usecases/get_exchange_rate_history_usecase.dart'
    as _i18;
import 'package:use_case/src/usecases/get_exchange_rate_usecase.dart' as _i712;
import 'package:use_case/src/usecases/get_settings_usecase.dart' as _i273;
import 'package:use_case/src/usecases/save_settings_usecase.dart' as _i395;
import 'package:use_case/src/usecases/search_currencies_usecase.dart' as _i236;

class UseCasePackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i241.GetCurrenciesProtocol>(
        () => _i554.GetCurrenciesUseCase(gh<_i611.CurrencyRepository>()));
    gh.factory<_i180.SearchCurrenciesProtocol>(
        () => _i236.SearchCurrenciesUseCase(gh<_i611.CurrencyRepository>()));
    gh.factory<_i441.SaveSettingsProtocol>(
        () => _i395.SaveSettingsUseCase(gh<_i805.SettingsRepository>()));
    gh.factory<_i466.GetExchangeRateHistoryProtocol>(() =>
        _i18.GetExchangeRateHistoryUseCase(gh<_i284.ExchangeRateRepository>()));
    gh.factory<_i872.GetSettingsProtocol>(
        () => _i273.GetSettingsUseCase(gh<_i805.SettingsRepository>()));
    gh.factory<_i743.ConvertCurrencyProtocol>(
        () => _i621.ConvertCurrencyUseCase(gh<_i346.ConversionRepository>()));
    gh.factory<_i160.ClearHistoryProtocol>(
        () => _i594.ClearHistoryUseCase(gh<_i346.ConversionRepository>()));
    gh.factory<_i843.GetConversionHistoryProtocol>(() =>
        _i346.GetConversionHistoryUseCase(gh<_i346.ConversionRepository>()));
    gh.factory<_i666.GetExchangeRateProtocol>(
        () => _i712.GetExchangeRateUseCase(gh<_i284.ExchangeRateRepository>()));
  }
}
