import 'package:app_core/app_core.dart';
import 'package:dio/dio.dart';

import 'interceptors/auth_interceptor.dart';
import 'interceptors/redacted_logging_interceptor.dart';
import 'interceptors/safe_retry_interceptor.dart';

/// Creates a [Dio] HTTP client configured from [environment] and optional
/// [sessionStore] / [lifecycleNotifier].
///
/// Calling `createDio()` with no arguments remains supported for unconfigured
/// foundation shells and defaults to safe timeouts and `Accept: application/json`.
Dio createDio({
  ApiEnvironmentConfig? environment,
  SessionStore? sessionStore,
  SessionLifecycleNotifier? lifecycleNotifier,
  HttpClientAdapter? httpClientAdapter,
  void Function(String message)? logger,
  bool enableSafeGetRetry = true,
  Duration retryDelay = const Duration(milliseconds: 250),
}) {
  final options = BaseOptions(
    baseUrl: environment?.baseUrl ?? '',
    connectTimeout: environment?.connectTimeout ?? const Duration(seconds: 15),
    receiveTimeout: environment?.receiveTimeout ?? const Duration(seconds: 20),
    sendTimeout: environment?.sendTimeout ?? const Duration(seconds: 20),
    headers: const <String, Object?>{'Accept': 'application/json'},
  );

  final dio = Dio(options);
  if (httpClientAdapter != null) {
    dio.httpClientAdapter = httpClientAdapter;
  }

  if (sessionStore != null) {
    final refreshDio = Dio(options);
    if (httpClientAdapter != null) {
      refreshDio.httpClientAdapter = httpClientAdapter;
    }
    if (logger != null) {
      refreshDio.interceptors.add(RedactedLoggingInterceptor(log: logger));
    }

    dio.interceptors.add(
      AuthInterceptor(
        sessionStore: sessionStore,
        refreshDio: refreshDio,
        retryDio: dio,
        lifecycleNotifier: lifecycleNotifier,
      ),
    );
  }

  if (enableSafeGetRetry) {
    dio.interceptors.add(
      SafeRetryInterceptor(dio: dio, retryDelay: retryDelay),
    );
  }

  if (logger != null) {
    dio.interceptors.add(RedactedLoggingInterceptor(log: logger));
  }

  return dio;
}
