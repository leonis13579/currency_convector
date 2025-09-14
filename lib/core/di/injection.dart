import 'package:data_layers/data_layers.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:use_case/use_case.dart';
import 'injection.config.dart';

final getIt = GetIt.instance;

@InjectableInit(
  includeMicroPackages: false,
  externalPackageModulesBefore: [
    ExternalModule(DataLayersPackageModule),
    ExternalModule(UseCasePackageModule),
  ],
)
Future<void> configureDependencies() async {
  // Инициализируем зависимости microPackages

  // Инициализируем основные зависимости приложения
  await getIt.init();
}
