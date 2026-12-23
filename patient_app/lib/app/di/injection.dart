import 'package:app_core/app_core.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:networking/networking.dart';
import 'package:patient_app/app/router/app_router.dart';
import 'package:patient_app/app/theme/theme_cubit.dart';
import 'package:patient_app/core/utils/cache_helper.dart';
import 'package:patient_app/core/utils/internet_connection_helper.dart';

final GetIt getIt = GetIt.instance;

void configureDependencies({ApiEnvironmentConfig? apiEnvironment}) {
  if (!getIt.isRegistered<CacheHelper>()) {
    getIt.registerLazySingleton<CacheHelper>(CacheHelper.new);
  }
  if (!getIt.isRegistered<ThemeCubit>()) {
    getIt.registerFactory<ThemeCubit>(() => ThemeCubit(getIt<CacheHelper>()));
  }
  if (!getIt.isRegistered<InternetConnectionHelper>()) {
    getIt.registerLazySingleton<InternetConnectionHelper>(
      InternetConnectionHelper.new,
    );
  }
  if (!getIt.isRegistered<Dio>()) {
    final environment = apiEnvironment ?? ApiEnvironmentConfig.localDev();
    getIt.registerLazySingleton<Dio>(
      () => createDio(
        environment: environment,
        logger: kDebugMode ? AppLogger.log : null,
      ),
    );
  }
  if (!getIt.isRegistered<GoRouter>()) {
    getIt.registerLazySingleton<GoRouter>(createAppRouter);
  }
}
