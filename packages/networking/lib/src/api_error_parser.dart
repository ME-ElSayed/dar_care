import 'package:app_core/app_core.dart';
import 'package:dio/dio.dart';

/// Maps [DioException] and ASP.NET Core error payloads into [AppFailure].
abstract final class ApiErrorParser {
  /// Converts a [DioException] into a typed [AppFailure].
  static AppFailure fromDioException(DioException exception) {
    return switch (exception.type) {
      DioExceptionType.cancel => const CancelledFailure(),
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout => const NetworkFailure(
        message: 'Connection timed out. Check your internet connection.',
      ),
      DioExceptionType.connectionError => const NetworkFailure(
        message: 'Unable to reach the server. Check your connection.',
      ),
      DioExceptionType.badCertificate => const NetworkFailure(
        message: 'Secure TLS connection verification failed.',
      ),
      DioExceptionType.badResponse => fromResponse(exception.response),
      DioExceptionType.unknown => const NetworkFailure(
        message: 'A network error occurred. Please try again.',
      ),
      // TODO: Handle this case.
      DioExceptionType.transformTimeout => throw UnimplementedError(),
    };
  }

  /// Converts a non-2xx [Response] into a typed [AppFailure].
  static AppFailure fromResponse(Response<dynamic>? response) {
    if (response == null) {
      return const UnexpectedFailure(message: 'Empty error response.');
    }

    final status = response.statusCode ?? 0;
    final parsed = _extractErrorDetails(response.data);
    final message = parsed.message ?? _defaultMessageForStatus(status);

    return switch (status) {
      400 || 422 => ValidationFailure(
        message: message,
        statusCode: status,
        serverCode: parsed.code,
        fieldErrors: parsed.fieldErrors,
      ),
      401 => UnauthorizedFailure(
        message: message,
        statusCode: status,
        serverCode: parsed.code,
      ),
      403 => ForbiddenFailure(
        message: message,
        statusCode: status,
        serverCode: parsed.code,
      ),
      404 => NotFoundFailure(
        message: message,
        statusCode: status,
        serverCode: parsed.code,
      ),
      409 => ConflictFailure(
        message: message,
        statusCode: status,
        serverCode: parsed.code,
      ),
      429 => RateLimitFailure(
        message: message,
        statusCode: status,
        serverCode: parsed.code,
      ),
      >= 500 && < 600 => ServerFailure(
        message: message,
        statusCode: status,
        serverCode: parsed.code,
      ),
      _ => UnexpectedFailure(
        message: message,
        statusCode: status == 0 ? null : status,
        serverCode: parsed.code,
      ),
    };
  }

  static ({
    String? code,
    String? message,
    Map<String, List<String>> fieldErrors,
  })
  _extractErrorDetails(dynamic data) {
    if (data is! Map) {
      if (data is String && data.trim().isNotEmpty && !_looksLikeHtml(data)) {
        return (
          code: null,
          message: data.trim(),
          fieldErrors: const <String, List<String>>{},
        );
      }
      return (
        code: null,
        message: null,
        fieldErrors: const <String, List<String>>{},
      );
    }

    final map = Map<String, dynamic>.from(data);
    final rawCode = map['code'];
    final code = rawCode is String && rawCode.trim().isNotEmpty
        ? rawCode.trim()
        : null;

    final fieldErrors = <String, List<String>>{};
    final listMessages = <String>[];
    final errors = map['errors'];
    if (errors is Map) {
      for (final entry in errors.entries) {
        final key = entry.key.toString();
        final value = entry.value;
        final messages = value is Iterable
            ? value.map((Object? item) => item.toString()).toList()
            : <String>[value.toString()];
        if (messages.isNotEmpty) {
          fieldErrors[key] = messages;
          listMessages.addAll(messages);
        }
      }
    } else if (errors is Iterable) {
      for (final item in errors) {
        final text = item.toString().trim();
        if (text.isNotEmpty) {
          listMessages.add(text);
        }
      }
    }

    final message = listMessages.isNotEmpty
        ? listMessages.join(' ')
        : _firstNonEmpty(<Object?>[
            map['detail'],
            map['message'],
            map['title'],
          ]);

    return (
      code: code,
      message: message,
      fieldErrors: Map<String, List<String>>.unmodifiable(fieldErrors),
    );
  }

  static String? _firstNonEmpty(List<Object?> candidates) {
    for (final candidate in candidates) {
      if (candidate is String && candidate.trim().isNotEmpty) {
        return candidate.trim();
      }
    }
    return null;
  }

  static bool _looksLikeHtml(String text) {
    final trimmed = text.trimLeft().toLowerCase();
    return trimmed.startsWith('<!doctype') || trimmed.startsWith('<html');
  }

  static String _defaultMessageForStatus(int status) {
    return switch (status) {
      400 || 422 => 'Please check the submitted information.',
      401 => 'Authentication required. Please sign in again.',
      403 => 'You do not have permission to perform this action.',
      404 => 'The requested resource was not found.',
      409 => 'This request conflicts with the current state.',
      429 => 'Too many requests. Please wait a moment and try again.',
      >= 500 && < 600 => 'Server is temporarily unavailable.',
      _ => 'Request failed.',
    };
  }
}
