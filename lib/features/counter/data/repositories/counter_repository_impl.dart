import '../../domain/entities/counter.dart';
import '../../domain/repositories/counter_repository.dart';
import '../datasources/counter_local_datasource.dart';
import '../models/counter_model.dart';

class CounterRepositoryImpl implements CounterRepository {
  final CounterLocalDataSource local;

  CounterRepositoryImpl(this.local);

  @override
  Future<Counter> getCount() async =>
      CounterModel(await local.getValue()).toEntity();

  @override
  Future<Counter> increment() async =>
      CounterModel(await local.increment()).toEntity();

  @override
  Future<Counter> decrement() async =>
      CounterModel(await local.decrement()).toEntity();

  @override
  Future<Counter> reset() async =>
      CounterModel(await local.reset()).toEntity();
}
