import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/get_historical_data_params.dart';
import '../entities/historical_data_entity.dart';
import '../repositories/currency_repository.dart';

class GetHistoricalData implements UseCase<HistoricalDataEntity, GetHistoricalDataParams> {
  final CurrencyRepository repository;
  GetHistoricalData(this.repository);


  @override
  Future<Either<Failure, HistoricalDataEntity>> call(GetHistoricalDataParams params) async {
    try {
      final result = await repository.getHistoricalData(params.from, params.to);
      return Right(result);
    } catch (e) {
      return const Left(ServerFailure());
    }
  }
}