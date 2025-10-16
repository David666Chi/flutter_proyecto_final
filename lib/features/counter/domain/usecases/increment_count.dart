import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../repositories/counter_repository.dart';
import '../entities/counter.dart';
import '../../../../core/usecases/usecase.dart';

class IncrementCount implements UseCase<Counter, NoParams> {
  final CounterRepository repo;
  IncrementCount(this.repo);

  @override
  Future<Either<Failure, Counter>> call(NoParams params) async {
    try {
      return Right(await repo.increment());
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
