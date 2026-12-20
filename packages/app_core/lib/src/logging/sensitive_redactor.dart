/// Redacts credentials, tokens, OTPs, and private medical/message fields
/// before writing structured diagnostic logs.
abstract final class SensitiveRedactor {
  static const String redactedValue = '[REDACTED]';

  static const Set<String> _sensitiveKeys = <String>{
    'authorization',
    'cookie',
    'set-cookie',
    'x-api-key',
    'password',
    'currentpassword',
    'newpassword',
    'accesstoken',
    'refreshtoken',
    'idtoken',
    'identitytoken',
    'applenonce',
    'appleauthorizationcode',
    'challengetoken',
    'sharedkey',
    'authenticatoruri',
    'recoverycodes',
    'code',
    'token',
    'otp',
    'email',
    'newemail',
    'phone',
    'phonenumber',
    'emergencycontactname',
    'emergencycontactphone',
    'text',
    'message',
    'body',
    'notes',
    'carenotes',
    'patientnotes',
    'comment',
  };

  /// Returns a redacted copy of [value] suitable for logs.
  static Object? redactValue(Object? value, {String? key}) {
    if (key != null && isSensitiveKey(key)) {
      return redactedValue;
    }
    if (value is Map) {
      return <String, Object?>{
        for (final entry in value.entries)
          entry.key.toString(): redactValue(
            entry.value,
            key: entry.key.toString(),
          ),
      };
    }
    if (value is Iterable) {
      return value.map((Object? item) => redactValue(item)).toList();
    }
    if (value is String && _looksLikeBearerToken(value)) {
      return 'Bearer $redactedValue';
    }
    return value;
  }

  /// Redacts HTTP headers while preserving non-sensitive header names.
  static Map<String, Object?> redactHeaders(Map<String, Object?> headers) {
    return <String, Object?>{
      for (final entry in headers.entries)
        entry.key: isSensitiveKey(entry.key)
            ? redactedValue
            : redactValue(entry.value, key: entry.key),
    };
  }

  /// Checks whether [key] matches a credential, token, OTP, or private field.
  static bool isSensitiveKey(String key) {
    final normalized = key.trim().toLowerCase().replaceAll(RegExp('[_-]'), '');
    return _sensitiveKeys.contains(normalized);
  }

  static bool _looksLikeBearerToken(String value) =>
      value.trimLeft().toLowerCase().startsWith('bearer ');
}
