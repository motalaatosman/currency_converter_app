import 'package:currency_converter_app/core/network/api_constants.dart';
import 'package:intl/intl.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/network/dio_client.dart';
import '../models/currency_model.dart';
import '../models/historical_data_model.dart';

abstract class CurrencyRemoteDataSource {
  Future<List<CurrencyModel>> fetchCurrencies();

  Future<double> convert(String from, String to, double amount);

  Future<HistoricalDataModel> fetchHistoricalData(String from, String to);
}

class CurrencyRemoteDataSourceImpl implements CurrencyRemoteDataSource {
  final DioClient client;

  CurrencyRemoteDataSourceImpl({required this.client});

  @override
  Future<List<CurrencyModel>> fetchCurrencies() async {
    try {
      final response = await client.get(
        ApiConstants.list,
        queryParameters: {"access_key": ApiConstants.apiKey},
      );

      if (response.statusCode == 200) {
        final data = response.data['currencies'] as Map<String, dynamic>;
        return data.entries
            .map(
              (e) => CurrencyModel(
                code: e.key,
                name: e.value,
                flagUrl:
                    "https://flagcdn.com/32x24/${e.key.substring(0, 2).toLowerCase()}.png",
              ),
            )
            .toList();
      } else {
        throw ServerException("Failed to fetch currencies");
      }
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<double> convert(String from, String to, double amount) async {
    try {
      final response = await client.get(
        ApiConstants.convert,
        queryParameters: {
          "access_key": ApiConstants.apiKey,
          "from": from,
          "to": to,
          "amount": amount,
        },
      );

      if (response.statusCode == 200) {
        final rate = (response.data['result'] as num).toDouble();
        return amount * rate;
      } else {
        throw ServerException("Failed to convert currency");
      }
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<HistoricalDataModel> fetchHistoricalData(
    String from,
    String to,
  ) async {
    final today = DateTime.now();
    final start = today.subtract(const Duration(days: 6));

    try {
      final response = await client.get(
        ApiConstants.historical,
        queryParameters: {
          "access_key": ApiConstants.apiKey,
          "source": from,
          "currencies": to,
          "start_date": DateFormat('yyyy-MM-dd').format(start),
          "end_date": DateFormat('yyyy-MM-dd').format(today),
        },
      );

      final data = response.data['quotes'] as Map<String, dynamic>?;

      if (data == null) {
        throw ServerException("No historical data returned");
      }

      final Map<DateTime, double> out = {};
      final key = "${from.toUpperCase()}${to.toUpperCase()}";

      data.forEach((dateStr, rateMap) {
        if (rateMap is Map<String, dynamic>) {
          final rate = (rateMap[key] as num?)?.toDouble();
          if (rate != null) {
            out[DateTime.parse(dateStr)] = rate;
          }
        }
      });

      return HistoricalDataModel(
        baseCurrency: from,
        targetCurrency: to,
        rates: out,
      );
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
