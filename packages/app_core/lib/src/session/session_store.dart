import 'dart:async';

import 'package:equatable/equatable.dart';

/// Persisted authentication token bundle issued by `/api/v1/auth/*`.
final class SessionTokens extends Equatable {
  const SessionTokens({
    required this.userId,
    required this.accessToken,
    required this.expiresAtUtc,
    required this.refreshToken,
    required this.refreshTokenExpiresAtUtc,
    required this.roles,
  });

  final String userId;
  final String accessToken;
  final DateTime expiresAtUtc;
  final String refreshToken;
  final DateTime refreshTokenExpiresAtUtc;
  final List<String> roles;

  /// Returns whether the access token is expired or within [clockSkew].
  bool isAccessTokenExpired({
    DateTime? nowUtc,
    Duration clockSkew = const Duration(seconds: 30),
  }) {
    final now = (nowUtc ?? DateTime.now()).toUtc();
    return !expiresAtUtc.toUtc().isAfter(now.add(clockSkew));
  }

  /// Returns whether the refresh token has expired.
  bool isRefreshTokenExpired({DateTime? nowUtc}) {
    final now = (nowUtc ?? DateTime.now()).toUtc();
    return !refreshTokenExpiresAtUtc.toUtc().isAfter(now);
  }

  @override
  List<Object?> get props => <Object?>[
    userId,
    accessToken,
    expiresAtUtc,
    refreshToken,
    refreshTokenExpiresAtUtc,
    roles,
  ];
}

/// Session state transition emitted by [SessionStore] or auth coordinators.
enum SessionLifecycleEvent {
  authenticated,
  refreshed,
  signedOut,
  sessionExpired,
}

/// Abstract secure token persistence contract implemented in app shells.
abstract interface class SessionStore {
  Future<SessionTokens?> read();
  Future<void> save(SessionTokens tokens);
  Future<void> clear();
}

/// Broadcasts session lifecycle transitions to app-level auth/router listeners.
final class SessionLifecycleNotifier {
  final StreamController<SessionLifecycleEvent> _controller =
      StreamController<SessionLifecycleEvent>.broadcast();

  Stream<SessionLifecycleEvent> get events => _controller.stream;

  void notify(SessionLifecycleEvent event) {
    if (!_controller.isClosed) {
      _controller.add(event);
    }
  }

  Future<void> dispose() => _controller.close();
}

/// In-memory [SessionStore] suitable for unit tests and ephemeral flows.
final class InMemorySessionStore implements SessionStore {
  SessionTokens? _tokens;

  @override
  Future<SessionTokens?> read() async => _tokens;

  @override
  Future<void> save(SessionTokens tokens) async {
    _tokens = tokens;
  }

  @override
  Future<void> clear() async {
    _tokens = null;
  }
}
