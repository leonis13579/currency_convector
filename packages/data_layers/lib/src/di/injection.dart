import 'package:exchangerate_api/exchangerate_api.dart';
import 'package:cpr_api/cpr_api.dart';
import 'package:injectable/injectable.dart';
import 'package:local_storage/local_storage.dart';

@InjectableInit.microPackage(externalPackageModulesBefore: [
  ExternalModule(LocalStoragePackageModule),
  ExternalModule(ExchangerateApiPackageModule),
  ExternalModule(CprApiPackageModule),
])
void configureDataLayersDependencies() {}
