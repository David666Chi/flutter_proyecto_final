
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../repositories/counter_repository.dart';
import '../entities/counter.dart';
import '../../../../core/usecases/usecase.dart';

class ResetCount implements UseCase<Counter, NoParams> {
  final CounterRepository repo;
  ResetCount(this.repo);

  @override
  Future<Either<Failure, Counter>> call(NoParams params) async {
    try {
      return Right(await repo.reset());
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
