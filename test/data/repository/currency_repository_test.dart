import 'package:currency_converter_app/features/currency/data/data_sources/currency_remote_data_source.dart';
import 'package:currency_converter_app/features/currency/data/data_sources/currency_local_data_source.dart';
import 'package:currency_converter_app/features/currency/data/repositories_impl/currency_repository_impl.dart';
import 'package:currency_converter_app/features/currency/data/models/currency_model.dart';
import 'package:currency_converter_app/features/currency/data/models/historical_data_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';

import 'currency_repository_test.mocks.dart';

@GenerateMocks([CurrencyRemoteDataSource, CurrencyLocalDataSource])
void main() {
  late MockCurrencyRemoteDataSource mockRemoteDataSource;
  late MockCurrencyLocalDataSource mockLocalDataSource;
  late CurrencyRepositoryImpl repository;

  setUp(() {
    mockRemoteDataSource = MockCurrencyRemoteDataSource();
    mockLocalDataSource = MockCurrencyLocalDataSource();
    repository = CurrencyRepositoryImpl(
      remoteDataSource: mockRemoteDataSource,
      localDataSource: mockLocalDataSource,
    );
  });

  group("Currency Repository", () {
    test('should return currency list from remote source', () async {
      final mockCurrencies = [
        const CurrencyModel(
          code: "USD",
          name: "US Dollar",
          flagUrl: "https://flagcdn.com/32x24/us.png",
        ),
        const CurrencyModel(
          code: "EUR",
          name: "Euro",
          flagUrl: "https://flagcdn.com/32x24/eu.png",
        ),
      ];

      when(mockLocalDataSource.hasCachedCurrencies()).thenReturn(false);
      when(
        mockRemoteDataSource.fetchCurrencies(),
      ).thenAnswer((_) async => mockCurrencies);
      when(
        mockLocalDataSource.cacheCurrencies(mockCurrencies),
      ).thenAnswer((_) async {});

      final result = await repository.getCurrencies();

      expect(result, isA<List<CurrencyModel>>());
      expect(result.length, 2);
      expect(result[0].code, "USD");
      expect(result[0].name, "US Dollar");
      expect(result[1].code, "EUR");
      expect(result[1].name, "Euro");
      verify(mockRemoteDataSource.fetchCurrencies()).called(1);
      verify(mockLocalDataSource.cacheCurrencies(mockCurrencies)).called(1);
    });

    test('should return conversion result', () async {
      when(
        mockRemoteDataSource.convert("USD", "EUR", 100),
      ).thenAnswer((_) async => 91.5);

      final result = await repository.convertCurrency("USD", "EUR", 100);

      expect(result, 91.5);
      verify(mockRemoteDataSource.convert("USD", "EUR", 100)).called(1);
    });

    test('should return historical data', () async {
      final mockHistoricalData = HistoricalDataModel(
        baseCurrency: "USD",
        targetCurrency: "EUR",
        rates: {DateTime(2025, 8, 22): 0.91, DateTime(2025, 8, 23): 0.92},
      );

      when(
        mockRemoteDataSource.fetchHistoricalData("USD", "EUR"),
      ).thenAnswer((_) async => mockHistoricalData);

      final result = await repository.getHistoricalData("USD", "EUR");

      expect(result, isA<HistoricalDataModel>());
      expect(result.baseCurrency, "USD");
      expect(result.targetCurrency, "EUR");
      expect(result.rates.length, 2);
      expect(result.rates[DateTime(2025, 8, 22)], 0.91);
      expect(result.rates[DateTime(2025, 8, 23)], 0.92);
      verify(mockRemoteDataSource.fetchHistoricalData("USD", "EUR")).called(1);
    });
  });
}
