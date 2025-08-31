import 'package:get_it/get_it.dart';
import 'package:hive_flutter/adapters.dart';

import 'core/network/dio_client.dart';
import 'features/currency/data/data_sources/currency_local_data_source.dart';
import 'features/currency/data/data_sources/currency_remote_data_source.dart';
import 'features/currency/data/repositories_impl/currency_repository_impl.dart';
import 'features/currency/domain/repositories/currency_repository.dart';
import 'features/currency/domain/usecases/convert_currency.dart';
import 'features/currency/domain/usecases/get_currencies.dart';
import 'features/currency/domain/usecases/get_historical_data.dart';
import 'features/currency/presentation/bloc/currency_bloc.dart';

final sl = GetIt.instance;

Future<void> init(Box currencyBox) async {
  // ============== CORE ==============
  sl.registerLazySingleton<DioClient>(() => DioClient());
  sl.registerLazySingleton<Box>(() => currencyBox);

  // ============== BLOC ==============
  sl.registerFactory(
        () => CurrencyBloc(
      getCurrencies: sl(),
      convertCurrency: sl(),
      getHistoricalData: sl(),
    ),
  );

  // ============== USE CASES ==============
  sl.registerLazySingleton(() => GetCurrencies(sl()));
  sl.registerLazySingleton(() => ConvertCurrency(sl()));
  sl.registerLazySingleton(() => GetHistoricalData(sl()));

  // ============== REPOSITORY ==============
  sl.registerLazySingleton<CurrencyRepository>(
        () => CurrencyRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );

  // ============== DATA SOURCES ==============
  sl.registerLazySingleton<CurrencyRemoteDataSource>(
        () => CurrencyRemoteDataSourceImpl(client: sl()),
  );

  sl.registerLazySingleton<CurrencyLocalDataSource>(
        () => CurrencyLocalDataSourceImpl(sl<Box>()),
  );

}