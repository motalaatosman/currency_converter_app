import 'package:currency_converter_app/core/network/api_constants.dart';
import 'package:currency_converter_app/core/network/dio_client.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late DioClient dio;
  const String apiKey = ApiConstants.apiKey;

  setUp(() {
    dio = DioClient();
  });

  group("Currency API Integration", () {
    test('should fetch currency list', () async {
      final response = await dio.get(
        ApiConstants.list,
        queryParameters: {'access_key': apiKey},
      );
      expect(response.statusCode, 200);
      expect(response.data['currencies'], isA<Map>());
      expect(response.data['success'], isTrue);
    });

    test('should fetch conversion result', () async {
      final response = await dio.get(
        ApiConstants.convert,
        queryParameters: {
          'access_key': apiKey,
          'from': 'USD',
          'to': 'EUR',
          'amount': 100,
        },
      );
      expect(response.statusCode, 200);
      expect(response.data['success'], isTrue);
      expect(response.data['result'], isNotNull);
    });

    test('should fetch historical timeframe data', () async {
      final response = await dio.get(
        ApiConstants.historical,
        queryParameters: {
          'access_key': apiKey,
          'start_date': '2025-01-01',
          'end_date': '2025-01-07',
          'source': 'USD',
          'currencies': 'EUR',
        },
      );
      expect(response.statusCode, 200);
      expect(response.data['success'], isTrue);
      expect(response.data['quotes'], isA<Map>());
    });
  });
}
