//@GeneratedMicroModule;LocalStoragePackageModule;package:local_storage/di/injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i2;

import 'package:injectable/injectable.dart' as _i1;
import 'package:local_storage/datasources/currency_local_storage.dart' as _i5;
import 'package:local_storage/datasources/exchange_local_storage.dart' as _i6;
import 'package:local_storage/datasources/settings_local_storage.dart' as _i4;
import 'package:local_storage/services/isar_service.dart' as _i3;

class LocalStoragePackageModule extends _i1.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i2.FutureOr<void> init(_i1.GetItHelper gh) async {
    await gh.factoryAsync<_i3.IsarService>(
      () {
        final i = _i3.IsarService();
        return i.initialize().then((_) => i);
      },
      preResolve: true,
    );
    gh.factory<_i4.SettingsLocalStorage>(
        () => _i4.SettingsLocalStorage(gh<_i3.IsarService>()));
    gh.factory<_i5.CurrencyLocalStorage>(
        () => _i5.CurrencyLocalStorage(gh<_i3.IsarService>()));
    gh.factory<_i6.ExchangeLocalStorage>(
        () => _i6.ExchangeLocalStorage(gh<_i3.IsarService>()));
  }
}
