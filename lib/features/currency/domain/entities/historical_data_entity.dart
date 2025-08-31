class HistoricalDataEntity {
  final String baseCurrency;
  final String targetCurrency;
  final Map<DateTime, double> rates;


  const HistoricalDataEntity({
    required this.baseCurrency,
    required this.targetCurrency,
    required this.rates,
  });
}