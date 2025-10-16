part of 'counter_cubit.dart';

abstract class CounterState extends Equatable {
  final int count;

  const CounterState(this.count);

  @override
  List<Object> get props => [count];
}

class CounterInitial extends CounterState {
  CounterInitial() : super(0);
}

class CounterLoading extends CounterState {
  CounterLoading(int count) : super(count);
}

class CounterLoaded extends CounterState {
  const CounterLoaded(int count) : super(count);
}

class CounterError extends CounterState {
  final String message;

  CounterError(int count, this.message) : super(count);

  @override
  List<Object> get props => [count, message];
}