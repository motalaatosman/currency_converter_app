abstract class CurrencyEvent {}

class LoadCurrenciesEvent extends CurrencyEvent {}

class ConvertCurrencyEvent extends CurrencyEvent {
  final String from;
  final String to;
  final double amount;
  ConvertCurrencyEvent(this.from, this.to, this.amount);
}

class LoadHistoricalDataEvent extends CurrencyEvent {
  final String from;
  final String to;
  LoadHistoricalDataEvent(this.from, this.to);
}