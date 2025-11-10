import 'package:get_it/get_it.dart';
import 'package:to_do_flutter/app/core/helpers/local_storage_helper.dart';
import 'package:to_do_flutter/app/core/logger/app_logger.dart';
import 'package:to_do_flutter/app/core/logger/app_logger_impl.dart';
import 'package:to_do_flutter/app/data/datasources/tasks_local_datasource.dart';
import 'package:to_do_flutter/app/data/repositories/tasks_repoistory_impl.dart';
import 'package:to_do_flutter/app/domain/repositories/tasks_repository.dart';
import 'package:to_do_flutter/app/domain/usecases/get_tasks.dart';
import 'package:to_do_flutter/app/domain/usecases/save_tasks.dart';
import 'package:to_do_flutter/app/presentation/home/bloc/home_bloc.dart';

GetIt sl = GetIt.instance;

Future<void> init() async {
  sl.registerSingleton<AppLogger>(AppLoggerImpl());

  await initPrefManager();
  dataSources();
  repositories();
  useCase();
  bloc();
}

// Register prefManager
Future<void> initPrefManager() async {
  final storage = LocalStorageHelper();

  sl.registerLazySingleton<LocalStorageHelper>(() => storage);
}

/// Register repositories
void repositories() {
  sl.registerLazySingleton<TasksRepository>(() => TasksRepositoryImpl(sl()));
}

/// Register dataSources
void dataSources() {
  sl.registerLazySingleton<TasksLocalDatasource>(
    () => TasksLocalDatasourceImpl(localStorage: sl(), log: sl()),
  );
}

void useCase() {
  /// Auth
  sl.registerLazySingleton(() => GetTasks(sl()));
  sl.registerLazySingleton(() => SaveTasks(sl()));
}

void bloc() {
  sl.registerFactory(
    () => HomeBloc(getTasks: sl(), saveTasks: sl(), log: sl()),
  );
}
