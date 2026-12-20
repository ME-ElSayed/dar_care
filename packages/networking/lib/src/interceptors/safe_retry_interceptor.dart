import 'dart:async';

import 'package:dio/dio.dart';

import 'auth_interceptor.dart';

/// Retries transient transport failures **only** for idempotent `GET`/`HEAD`
/// requests. Non-idempotent writes (`POST`, `PUT`, `PATCH`, `DELETE`) are
/// never retried automatically.
final class SafeRetryInterceptor extends Interceptor {
  SafeRetryInterceptor({
    required this._dio,
    this.maxRetries = 1,
    this.retryDelay = const Duration(milliseconds: 250),
  });

  final Dio _dio;
  final int maxRetries;
  final Duration retryDelay;

  static const Set<String> _idempotentMethods = <String>{'GET', 'HEAD'};

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final method = options.method.toUpperCase();
    final retryCount =
        (options.extra[DioRequestExtras.retryCount] as int?) ?? 0;

    if (!_idempotentMethods.contains(method) ||
        retryCount >= maxRetries ||
        !_isTransientTransportError(err)) {
      handler.next(err);
      return;
    }

    if (retryDelay > Duration.zero) {
      await Future<void>.delayed(retryDelay);
    }

    final retryOptions = options.copyWith(
      extra: <String, dynamic>{
        ...options.extra,
        DioRequestExtras.retryCount: retryCount + 1,
      },
    );

    try {
      final response = await _dio.fetch<dynamic>(retryOptions);
      handler.resolve(response);
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }

  bool _isTransientTransportError(DioException err) {
    return switch (err.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.connectionError => true,
      _ => false,
    };
  }
}
