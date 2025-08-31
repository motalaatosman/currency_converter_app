import 'package:bloc/bloc.dart';
import 'package:currency_converter_app/core/usecases/usecase.dart';

import '../../domain/entities/convert_currency_params.dart';
import '../../domain/entities/get_historical_data_params.dart';
import '../../domain/usecases/convert_currency.dart';
import '../../domain/usecases/get_currencies.dart';
import '../../domain/usecases/get_historical_data.dart';
import 'currency_event.dart';
import 'currency_state.dart';

class CurrencyBloc extends Bloc<CurrencyEvent, CurrencyState> {
  final GetCurrencies getCurrencies;
  final ConvertCurrency convertCurrency;
  final GetHistoricalData getHistoricalData;

  CurrencyBloc({
    required this.getCurrencies,
    required this.convertCurrency,
    required this.getHistoricalData,
  }) : super(const CurrencyState()) {
    on<LoadCurrenciesEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true, errorMessage: null));

      final result = await getCurrencies(NoParams());
      result.fold(
        (failure) {
          emit(
            state.copyWith(
              isLoading: false,
              errorMessage: "Failed to load currencies",
            ),
          );
        },
        (currencies) {
          emit(state.copyWith(isLoading: false, currencies: currencies));
        },
      );
    });

    on<ConvertCurrencyEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true, errorMessage: null));

      final result = await convertCurrency(
        ConvertCurrencyParams(event.from, event.to, event.amount),
      );

      result.fold(
        (failure) {
          emit(
            state.copyWith(isLoading: false, errorMessage: "Conversion failed"),
          );
        },
        (converted) {
          emit(state.copyWith(isLoading: false, conversionResult: converted));
        },
      );
    });

    on<LoadHistoricalDataEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true, errorMessage: null));

      final result = await getHistoricalData(
        GetHistoricalDataParams(event.from, event.to),
      );

      result.fold(
        (failure) {
          emit(
            state.copyWith(
              isLoading: false,
              errorMessage: "Failed to load historical data",
            ),
          );
        },
        (historical) {
          emit(state.copyWith(isLoading: false, historical: historical));
        },
      );
    });
  }
}
