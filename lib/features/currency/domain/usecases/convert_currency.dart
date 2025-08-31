import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/convert_currency_params.dart';
import '../repositories/currency_repository.dart';

class ConvertCurrency implements UseCase<double, ConvertCurrencyParams> {
  final CurrencyRepository repository;

  ConvertCurrency(this.repository);

  @override
  Future<Either<Failure, double>> call(ConvertCurrencyParams params) async {
    try {
      final result = await repository.convertCurrency(
        params.from,
        params.to,
        params.amount,
      );
      return Right(result);
    } catch (e) {
      return const Left(ServerFailure());
    }
  }
}
