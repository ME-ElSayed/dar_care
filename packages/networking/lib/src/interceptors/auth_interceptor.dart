import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:dio/dio.dart';

import '../api_endpoints.dart';

/// Request extra keys controlling auth and retry behavior.
abstract final class DioRequestExtras {
  static const String skipAuth = 'darCareSkipAuth';
  static const String authRetried = 'darCareAuthRetried';
  static const String retryCount = 'darCareRetryCount';
}

/// Injects `Authorization: Bearer <accessToken>` and coordinates single-flight
/// refresh token rotation on HTTP `401` responses.
///
/// `403 Forbidden` responses never trigger token refresh.
final class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this._sessionStore,
    required this._refreshDio,
    required this._retryDio,
    this._lifecycleNotifier,
  });

  final SessionStore _sessionStore;
  final Dio _refreshDio;
  final Dio _retryDio;
  final SessionLifecycleNotifier? _lifecycleNotifier;

  Future<SessionTokens?>? _inFlightRefresh;

  static const Set<String> _publicAuthPaths = <String>{
    ApiEndpoints.authRegisterPatient,
    ApiEndpoints.authRegisterNurse,
    ApiEndpoints.authLogin,
    ApiEndpoints.authGoogleConfig,
    ApiEndpoints.authGoogle,
    ApiEndpoints.authApple,
    ApiEndpoints.authAuthenticatorLogin,
    ApiEndpoints.authRefresh,
    ApiEndpoints.authResendVerification,
    ApiEndpoints.authVerifyEmail,
    ApiEndpoints.authForgotPassword,
    ApiEndpoints.authResetPassword,
  };

  static const Set<String> _neverRefreshOn401Paths = <String>{
    ..._publicAuthPaths,
    ApiEndpoints.authDeleteAccount,
  };

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (_shouldSkipAuth(options)) {
      handler.next(options);
      return;
    }

    final tokens = await _sessionStore.read();
    if (tokens != null && tokens.accessToken.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer ${tokens.accessToken}';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final response = err.response;
    final options = err.requestOptions;

    if (response?.statusCode != 401 || _cannotRefresh(options)) {
      handler.next(err);
      return;
    }

    final sentToken = _extractSentBearerToken(options);
    final refreshed = await _refreshSingleFlight(sentToken: sentToken);
    if (refreshed == null) {
      handler.next(err);
      return;
    }

    final retryOptions = options.copyWith(
      headers: <String, dynamic>{
        ...options.headers,
        'Authorization': 'Bearer ${refreshed.accessToken}',
      },
      extra: <String, dynamic>{
        ...options.extra,
        DioRequestExtras.authRetried: true,
      },
    );

    try {
      final retriedResponse = await _retryDio.fetch<dynamic>(retryOptions);
      handler.resolve(retriedResponse);
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }

  bool _shouldSkipAuth(RequestOptions options) {
    if (options.extra[DioRequestExtras.skipAuth] == true) {
      return true;
    }
    return _publicAuthPaths.contains(_normalizedPath(options));
  }

  bool _cannotRefresh(RequestOptions options) {
    if (options.extra[DioRequestExtras.skipAuth] == true ||
        options.extra[DioRequestExtras.authRetried] == true) {
      return true;
    }
    return _neverRefreshOn401Paths.contains(_normalizedPath(options));
  }

  String _normalizedPath(RequestOptions options) => options.uri.path;

  String? _extractSentBearerToken(RequestOptions options) {
    final header = options.headers['Authorization']?.toString();
    if (header == null || !header.startsWith('Bearer ')) {
      return null;
    }
    return header.substring('Bearer '.length);
  }

  Future<SessionTokens?> _refreshSingleFlight({String? sentToken}) async {
    final current = await _sessionStore.read();
    if (current != null &&
        sentToken != null &&
        current.accessToken != sentToken &&
        !current.isAccessTokenExpired()) {
      return current;
    }

    final existing = _inFlightRefresh;
    if (existing != null) {
      return existing;
    }

    final future = _performRefresh(current);
    _inFlightRefresh = future;
    try {
      return await future;
    } finally {
      if (identical(_inFlightRefresh, future)) {
        _inFlightRefresh = null;
      }
    }
  }

  Future<SessionTokens?> _performRefresh(SessionTokens? current) async {
    if (current == null ||
        current.refreshToken.isEmpty ||
        current.isRefreshTokenExpired()) {
      await _expireSession();
      return null;
    }

    try {
      final response = await _refreshDio.post<Map<String, dynamic>>(
        ApiEndpoints.authRefresh,
        data: <String, Object?>{'refreshToken': current.refreshToken},
        options: Options(
          extra: const <String, Object?>{DioRequestExtras.skipAuth: true},
        ),
      );
      final data = response.data;
      if (response.statusCode != 200 || data == null) {
        await _expireSession();
        return null;
      }

      final updated = _parseAuthResponse(data);
      if (updated == null) {
        await _expireSession();
        return null;
      }

      await _sessionStore.save(updated);
      _lifecycleNotifier?.notify(SessionLifecycleEvent.refreshed);
      return updated;
    } on DioException {
      await _expireSession();
      return null;
    }
  }

  Future<void> _expireSession() async {
    await _sessionStore.clear();
    _lifecycleNotifier?.notify(SessionLifecycleEvent.sessionExpired);
  }

  SessionTokens? _parseAuthResponse(Map<String, dynamic> data) {
    final userId = data['userId']?.toString();
    final accessToken = data['accessToken']?.toString();
    final refreshToken = data['refreshToken']?.toString();
    final expiresAt = DateTime.tryParse(data['expiresAtUtc']?.toString() ?? '');
    final refreshExpiresAt = DateTime.tryParse(
      data['refreshTokenExpiresAtUtc']?.toString() ?? '',
    );
    final rawRoles = data['roles'];
    final roles = rawRoles is Iterable
        ? rawRoles.map((Object? role) => role.toString()).toList()
        : const <String>[];

    if (userId == null ||
        userId.isEmpty ||
        accessToken == null ||
        accessToken.isEmpty ||
        refreshToken == null ||
        refreshToken.isEmpty ||
        expiresAt == null ||
        refreshExpiresAt == null) {
      return null;
    }

    return SessionTokens(
      userId: userId,
      accessToken: accessToken,
      expiresAtUtc: expiresAt.toUtc(),
      refreshToken: refreshToken,
      refreshTokenExpiresAtUtc: refreshExpiresAt.toUtc(),
      roles: List<String>.unmodifiable(roles),
    );
  }
}
