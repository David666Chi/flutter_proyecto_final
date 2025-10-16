import 'package:get_it/get_it.dart';
import '../../features/counter/data/datasources/counter_local_datasource.dart';
import '../../features/counter/data/repositories/counter_repository_impl.dart';
import '../../features/counter/domain/repositories/counter_repository.dart';
import '../../features/counter/domain/usecases/decrement_count.dart';
import '../../features/counter/domain/usecases/get_count.dart';
import '../../features/counter/domain/usecases/increment_count.dart';
import '../../features/counter/domain/usecases/reset_count.dart';
import '../../features/counter/presentation/cubit/counter_cubit.dart';

final sl = GetIt.instance;

void init() {
  // Cubit
  sl.registerFactory(
    () => CounterCubit(
      getCount: sl(),
      incrementCount: sl(),
      decrementCount: sl(),
      resetCount: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetCount(sl()));
  sl.registerLazySingleton(() => IncrementCount(sl()));
  sl.registerLazySingleton(() => DecrementCount(sl()));
  sl.registerLazySingleton(() => ResetCount(sl()));

  // Repository
  sl.registerLazySingleton<CounterRepository>(
    () => CounterRepositoryImpl(sl()),
  );

  // Data sources
  sl.registerLazySingleton<CounterLocalDataSource>(
    () => CounterLocalDataSourceImpl(),
  );
}
