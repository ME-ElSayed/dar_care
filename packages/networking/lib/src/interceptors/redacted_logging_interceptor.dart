import 'dart:typed_data';

import 'package:app_core/app_core.dart';
import 'package:dio/dio.dart';

/// Structured HTTP logger that redacts credentials, tokens, OTPs, and
/// suppresses binary/multipart or private health/message payloads.
final class RedactedLoggingInterceptor extends Interceptor {
  RedactedLoggingInterceptor({required this._log});

  final void Function(String message) _log;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final headers = SensitiveRedactor.redactHeaders(
      Map<String, Object?>.from(options.headers),
    );
    final body = _sanitizeBody(options.data, options.path);
    _log(
      'HTTP -> ${options.method} ${options.uri.path} '
      'headers=$headers body=$body',
    );
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    final body = _sanitizeBody(response.data, response.requestOptions.uri.path);
    _log(
      'HTTP <- ${response.statusCode} ${response.requestOptions.method} '
      '${response.requestOptions.uri.path} body=$body',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final body = _sanitizeBody(err.response?.data, err.requestOptions.uri.path);
    _log(
      'HTTP !! ${err.response?.statusCode ?? err.type.name} '
      '${err.requestOptions.method} ${err.requestOptions.uri.path} body=$body',
    );
    handler.next(err);
  }

  Object? _sanitizeBody(Object? data, String path) {
    if (data == null) return null;
    if (data is FormData || data is Stream || data is Uint8List) {
      return '[BINARY/MULTIPART OMITTED]';
    }
    if (_isSensitiveEndpoint(path)) {
      return '[SENSITIVE PAYLOAD OMITTED]';
    }
    return SensitiveRedactor.redactValue(data);
  }

  bool _isSensitiveEndpoint(String path) {
    return path.contains('/prescriptions') ||
        path.contains('/conversations') ||
        path.contains('/attachments') ||
        path.contains('/support/tickets');
  }
}
