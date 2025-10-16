import '../entities/counter.dart';

abstract class CounterRepository {
  Future<Counter> getCount();
  Future<Counter> increment();
  Future<Counter> decrement();
  Future<Counter> reset();
}
