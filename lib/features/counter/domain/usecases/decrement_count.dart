
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../repositories/counter_repository.dart';
import '../entities/counter.dart';
import '../../../../core/usecases/usecase.dart';

class DecrementCount implements UseCase<Counter, NoParams> {
  final CounterRepository repo;
  DecrementCount(this.repo);

  @override
  Future<Either<Failure, Counter>> call(NoParams params) async {
    try {
      return Right(await repo.decrement());
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
