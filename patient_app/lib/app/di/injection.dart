import 'package:app_core/app_core.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:networking/networking.dart';
import 'package:patient_app/app/router/app_router.dart';

final GetIt getIt = GetIt.instance;

void configureDependencies({ApiEnvironmentConfig? apiEnvironment}) {
  if (!getIt.isRegistered<Dio>()) {
    final environment = apiEnvironment ?? ApiEnvironmentConfig.localDev();
    getIt.registerLazySingleton<Dio>(() => createDio(environment: environment));
  }
  if (!getIt.isRegistered<GoRouter>()) {
    getIt.registerLazySingleton<GoRouter>(createAppRouter);
  }
}
