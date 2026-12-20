import 'package:equatable/equatable.dart';

/// Base failure type shared across transport, storage, and domain layers.
sealed class AppFailure extends Equatable {
  const AppFailure({
    required this.message,
    this.statusCode,
    this.serverCode,
    this.fieldErrors = const <String, List<String>>{},
  });

  /// Safe, display-ready summary without raw sensitive payloads.
  final String message;

  /// Optional HTTP status code associated with the failure.
  final int? statusCode;

  /// Optional backend machine code (e.g. `reauth_required`, `active_bookings`).
  final String? serverCode;

  /// Optional field-keyed validation messages returned by the backend.
  final Map<String, List<String>> fieldErrors;

  @override
  List<Object?> get props => <Object?>[
    message,
    statusCode,
    serverCode,
    fieldErrors,
  ];
}

/// Connectivity, DNS, TLS, or timeout failure before an HTTP response arrived.
final class NetworkFailure extends AppFailure {
  const NetworkFailure({required super.message});
}

/// Authentication failure (HTTP 401) requiring sign-in or re-authentication.
final class UnauthorizedFailure extends AppFailure {
  const UnauthorizedFailure({
    required super.message,
    super.statusCode = 401,
    super.serverCode,
  });
}

/// Permission or policy denial (HTTP 403) that token refresh will not resolve.
final class ForbiddenFailure extends AppFailure {
  const ForbiddenFailure({
    required super.message,
    super.statusCode = 403,
    super.serverCode,
  });
}

/// Input validation or malformed request failure (HTTP 400/422).
final class ValidationFailure extends AppFailure {
  const ValidationFailure({
    required super.message,
    super.statusCode = 400,
    super.serverCode,
    super.fieldErrors,
  });
}

/// Resource state or uniqueness conflict (HTTP 409).
final class ConflictFailure extends AppFailure {
  const ConflictFailure({
    required super.message,
    super.statusCode = 409,
    super.serverCode,
  });
}

/// Missing or concealed resource (HTTP 404).
final class NotFoundFailure extends AppFailure {
  const NotFoundFailure({
    required super.message,
    super.statusCode = 404,
    super.serverCode,
  });
}

/// Rate limit exceeded (HTTP 429).
final class RateLimitFailure extends AppFailure {
  const RateLimitFailure({
    required super.message,
    super.statusCode = 429,
    super.serverCode,
  });
}

/// Upstream server or dependency failure (HTTP 5xx).
final class ServerFailure extends AppFailure {
  const ServerFailure({
    required super.message,
    super.statusCode,
    super.serverCode,
  });
}

/// Explicitly cancelled request.
final class CancelledFailure extends AppFailure {
  const CancelledFailure({super.message = 'Request cancelled.'});
}

/// Fallback failure for unexpected client or serialization errors.
final class UnexpectedFailure extends AppFailure {
  const UnexpectedFailure({
    required super.message,
    super.statusCode,
    super.serverCode,
  });
}
