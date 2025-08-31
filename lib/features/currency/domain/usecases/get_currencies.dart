import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/currency_entity.dart';
import '../repositories/currency_repository.dart';

class GetCurrencies implements UseCase<List<CurrencyEntity>, NoParams> {
  final CurrencyRepository repository;
  GetCurrencies(this.repository);


  @override
  Future<Either<Failure, List<CurrencyEntity>>> call(NoParams params) async {
    try {
      final result = await repository.getCurrencies();
      return Right(result);
    } catch (e) {
      return const Left(ServerFailure());
    }
  }
}