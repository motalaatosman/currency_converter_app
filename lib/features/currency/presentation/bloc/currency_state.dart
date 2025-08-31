import '../../domain/entities/currency_entity.dart';
import '../../domain/entities/historical_data_entity.dart';
import 'package:equatable/equatable.dart';



class CurrencyState extends Equatable {
  final List<CurrencyEntity> currencies;
  final double? conversionResult;
  final HistoricalDataEntity? historical;
  final bool isLoading;
  final String? errorMessage;

  const CurrencyState({
    this.currencies = const [],
    this.conversionResult,
    this.historical,
    this.isLoading = false,
    this.errorMessage,
  });

  CurrencyState copyWith({
    List<CurrencyEntity>? currencies,
    double? conversionResult,
    HistoricalDataEntity? historical,
    bool? isLoading,
    String? errorMessage,
  }) {
    return CurrencyState(
      currencies: currencies ?? this.currencies,
      conversionResult: conversionResult ?? this.conversionResult,
      historical: historical ?? this.historical,
      isLoading: isLoading ?? false,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props =>
      [currencies, conversionResult, historical, isLoading, errorMessage];
}

