import '../entities/currency_entity.dart';
import '../entities/historical_data_entity.dart';

abstract class CurrencyRepository {
  Future<List<CurrencyEntity>> getCurrencies();

  Future<double> convertCurrency(String from, String to, double amount);

  Future<HistoricalDataEntity> getHistoricalData(String from, String to);
}
