import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../repositories/counter_repository.dart';
import '../entities/counter.dart';
import '../../../../core/usecases/usecase.dart';

class GetCount implements UseCase<Counter, NoParams> {
  final CounterRepository repo;
  GetCount(this.repo);

  @override
  Future<Either<Failure, Counter>> call(NoParams params) async {
    try {
      return Right(await repo.getCount());
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
