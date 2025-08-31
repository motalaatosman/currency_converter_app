import 'package:hive/hive.dart';

import '../models/currency_model.dart';

abstract class CurrencyLocalDataSource {
  Future<void> cacheCurrencies(List<CurrencyModel> currencies);
  Future<List<CurrencyModel>> getLastCurrencies();
  bool hasCachedCurrencies();
}

class CurrencyLocalDataSourceImpl implements CurrencyLocalDataSource {
  final Box box;
  CurrencyLocalDataSourceImpl(this.box);

  @override
  Future<void> cacheCurrencies(List<CurrencyModel> currencies) async {
    await box.put('currencies',
        currencies.map((e) => e.toJson()).toList()); // save as List<Map>
  }

  @override
  Future<List<CurrencyModel>> getLastCurrencies() async {
    final data = box.get('currencies');
    if (data != null) {
      return (data as List)
          .map((e) => CurrencyModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    }
    return [];
  }

  @override
  bool hasCachedCurrencies() {
    return box.containsKey('currencies') &&
        (box.get('currencies') as List).isNotEmpty;
  }
}