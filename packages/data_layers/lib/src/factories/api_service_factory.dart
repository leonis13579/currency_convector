import 'package:data/data.dart';
import 'package:data_layers/src/factories/api_service.dart';
import 'package:injectable/injectable.dart';
import 'package:exchangerate_api/exchangerate_api.dart';
import 'package:cpr_api/cpr_api.dart';

@injectable
class ApiServiceFactory {
  final ExchangerateApiSource _exchangerateSource;
  final CbrApiSource _cbrSource;

  ApiServiceFactory(this._exchangerateSource, this._cbrSource);

  /// Получение API сервиса в зависимости от источника курсов
  ApiService getApiService(RateSource rateSource) {
    switch (rateSource) {
      case RateSource.exchangerate:
        return _exchangerateSource;
      case RateSource.centralBank:
        return _cbrSource;
    }
  }
}
