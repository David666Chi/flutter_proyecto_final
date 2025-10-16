import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_count.dart';
import '../../domain/usecases/increment_count.dart';
import '../../domain/usecases/decrement_count.dart';
import '../../domain/usecases/reset_count.dart';

part 'counter_state.dart';

class CounterCubit extends Cubit<CounterState> {
  final GetCount getCount;
  final IncrementCount incrementCount;
  final DecrementCount decrementCount;
  final ResetCount resetCount;

  CounterCubit({
    required this.getCount,
    required this.incrementCount,
    required this.decrementCount,
    required this.resetCount,
  }) : super(CounterInitial());

  Future<void> loadCounter() async {
    emit(CounterLoading(state.count));
    final result = await getCount(NoParams());
    result.fold(
      (failure) => emit(CounterError(state.count, 'Failed to load count')),
      (count) => emit(CounterLoaded(count.value)),
    );
  }

  Future<void> increment() async {
    final result = await incrementCount(NoParams());
    result.fold(
      (failure) => emit(CounterError(state.count, 'Failed to increment count')),
      (count) => emit(CounterLoaded(count.value)),
    );
  }

  Future<void> decrement() async {
    final result = await decrementCount(NoParams());
    result.fold(
      (failure) => emit(CounterError(state.count, 'Failed to decrement count')),
      (count) => emit(CounterLoaded(count.value)),
    );
  }

  Future<void> reset() async {
    final result = await resetCount(NoParams());
    result.fold(
      (failure) => emit(CounterError(state.count, 'Failed to reset count')),
      (count) => emit(CounterLoaded(count.value)),
    );
  }
}