import 'dart:developer' as developer;

import 'sensitive_redactor.dart';

/// Debug-only structured logger that redacts credentials, tokens, OTPs, and
/// private payloads before emitting developer log entries.
abstract final class AppLogger {
  static final RegExp _inlineBearerPattern = RegExp(
    r'Bearer\s+[A-Za-z0-9\-._~+/]+=*',
    caseSensitive: false,
  );

  static bool get _isDebugMode {
    var debug = false;
    assert(() {
      debug = true;
      return true;
    }());
    return debug;
  }

  /// Logs [message] in debug builds only after redacting sensitive values.
  ///
  /// When [sink] is supplied, formatted output is also forwarded to it in debug
  /// builds (primarily for deterministic unit tests).
  static void log(
    String message, {
    String name = 'DAR_CARE',
    Object? data,
    Object? error,
    StackTrace? stackTrace,
    void Function(String formatted)? sink,
  }) {
    if (!_isDebugMode) {
      return;
    }

    final formatted = formatMessage(message, data: data, error: error);
    if (sink != null) {
      sink(formatted);
      return;
    }

    developer.log(
      formatted,
      name: name,
      error: error == null ? null : _sanitizeText(error.toString()),
      stackTrace: stackTrace,
    );
  }

  /// Formats and redacts [message] along with optional [data] and [error].
  static String formatMessage(String message, {Object? data, Object? error}) {
    final buffer = StringBuffer(_sanitizeText(message));
    if (data != null) {
      buffer.write(' | data=${SensitiveRedactor.redactValue(data)}');
    }
    if (error != null) {
      buffer.write(' | error=${_sanitizeText(error.toString())}');
    }
    return buffer.toString();
  }

  static String _sanitizeText(String text) {
    final redacted = SensitiveRedactor.redactValue(text).toString();
    return redacted.replaceAll(
      _inlineBearerPattern,
      'Bearer ${SensitiveRedactor.redactedValue}',
    );
  }
}
