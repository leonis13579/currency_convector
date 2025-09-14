//@GeneratedMicroModule;DataLayersPackageModule;package:data_layers/src/di/injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i2;

import 'package:cpr_api/cpr_api.dart' as _i5;
import 'package:data_layers/data_layers.dart' as _i12;
import 'package:data_layers/src/factories/api_service_factory.dart' as _i6;
import 'package:data_layers/src/repositories/conversion_repository_impl.dart'
    as _i9;
import 'package:data_layers/src/repositories/currency_repository_impl.dart'
    as _i10;
import 'package:data_layers/src/repositories/exchange_rate_repository_impl.dart'
    as _i11;
import 'package:data_layers/src/repositories/settings_repository_impl.dart'
    as _i8;
import 'package:exchangerate_api/exchangerate_api.dart' as _i4;
import 'package:injectable/injectable.dart' as _i1;
import 'package:local_storage/local_storage.dart' as _i3;
import 'package:use_case/use_case.dart' as _i7;

class DataLayersPackageModule extends _i1.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i2.FutureOr<void> init(_i1.GetItHelper gh) async {
    await _i3.LocalStoragePackageModule().init(gh);
    await _i4.ExchangerateApiPackageModule().init(gh);
    await _i5.CprApiPackageModule().init(gh);
    gh.factory<_i6.ApiServiceFactory>(() => _i6.ApiServiceFactory(
          gh<_i4.ExchangerateApiSource>(),
          gh<_i5.CbrApiSource>(),
        ));
    gh.factory<_i7.SettingsRepository>(() => _i8.SettingsRepositoryImpl(
          gh<_i3.SettingsLocalStorage>(),
          gh<_i3.CurrencyLocalStorage>(),
          gh<_i3.ExchangeLocalStorage>(),
        ));
    gh.factory<_i7.ConversionRepository>(() => _i9.ConversionRepositoryImpl(
          gh<_i6.ApiServiceFactory>(),
          gh<_i3.CurrencyLocalStorage>(),
          gh<_i7.SettingsRepository>(),
        ));
    gh.factory<_i7.CurrencyRepository>(() => _i10.CurrencyRepositoryImpl(
          gh<_i6.ApiServiceFactory>(),
          gh<_i3.CurrencyLocalStorage>(),
          gh<_i7.SettingsRepository>(),
        ));
    gh.factory<_i7.ExchangeRateRepository>(
        () => _i11.ExchangeRateRepositoryImpl(
              gh<_i6.ApiServiceFactory>(),
              gh<_i7.SettingsRepository>(),
              gh<_i12.ExchangeLocalStorage>(),
            ));
  }
}
