import '../../domain/entities/currency_entity.dart';
import '../../domain/entities/historical_data_entity.dart';
import '../../domain/repositories/currency_repository.dart';
import '../data_sources/currency_local_data_source.dart';
import '../data_sources/currency_remote_data_source.dart';

class CurrencyRepositoryImpl implements CurrencyRepository {
  final CurrencyRemoteDataSource remoteDataSource;
  final CurrencyLocalDataSource localDataSource;


  CurrencyRepositoryImpl({required this.remoteDataSource, required this.localDataSource});


  @override
  Future<List<CurrencyEntity>> getCurrencies() async {
    if (localDataSource.hasCachedCurrencies()) {
      return await localDataSource.getLastCurrencies();
    } else {
      final currencies = await remoteDataSource.fetchCurrencies();
      await localDataSource.cacheCurrencies(currencies);
      return currencies;
    }
  }


  @override
  Future<double> convertCurrency(String from, String to, double amount) async {
    return await remoteDataSource.convert(from, to, amount);
  }


  @override
  Future<HistoricalDataEntity> getHistoricalData(String from, String to) async {
    return await remoteDataSource.fetchHistoricalData(from, to);
  }
}