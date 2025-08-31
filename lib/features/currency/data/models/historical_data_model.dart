import '../../domain/entities/historical_data_entity.dart';

class HistoricalDataModel extends HistoricalDataEntity {
  const HistoricalDataModel({
    required super.baseCurrency,
    required super.targetCurrency,
    required super.rates,
  });


  factory HistoricalDataModel.fromJson(Map<String, dynamic> json) {
    return HistoricalDataModel(
      baseCurrency: json['base'],
      targetCurrency: json['target'],
      rates: (json['rates'] as Map<String, dynamic>).map(
            (k, v) => MapEntry(DateTime.parse(k), (v as num).toDouble()),
      ),
    );
  }
}