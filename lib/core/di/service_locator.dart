import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/datasources/task_local_datasource.dart';
import '../../data/datasources/task_local_datasource_impl.dart';
import '../../data/repositories/task_repository_impl.dart';
import '../../domain/repositories/task_repository.dart';
import '../../domain/usecases/add_task.dart';
import '../../domain/usecases/clear_completed_tasks.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/get_tasks.dart';
import '../../domain/usecases/toggle_task.dart';
import '../../presentation/bloc/task_bloc.dart';
import '../../presentation/bloc/theme_cubit.dart';
import '../storage/storage_client.dart';

final GetIt sl = GetIt.instance;

Future<void> setupServiceLocator() async {
  // Storage Client
  final sharedPreferences = await SharedPreferences.getInstance();
  final storageClient = SharedPreferencesStorageClient(sharedPreferences);
  sl.registerSingleton<StorageClient>(storageClient);

  // Data Sources
  sl.registerLazySingleton<TaskLocalDataSource>(
    () => TaskLocalDataSourceImpl(storageClient: sl()),
  );

  // Repositories
  sl.registerLazySingleton<TaskRepository>(
    () => TaskRepositoryImpl(localDataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetTasks(sl()));
  sl.registerLazySingleton(() => AddTask(sl()));
  sl.registerLazySingleton(() => ToggleTask(sl()));
  sl.registerLazySingleton(() => DeleteTask(sl()));
  sl.registerLazySingleton(() => ClearCompletedTasks(sl()));

  // BLoC & Cubit
  sl.registerFactory(
    () => TaskBloc(
      getTasks: sl(),
      addTask: sl(),
      toggleTask: sl(),
      deleteTask: sl(),
      clearCompletedTasks: sl(),
    ),
  );
  sl.registerFactory(() => ThemeCubit());
}
