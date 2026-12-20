import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:app_core/app_core.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:networking/networking.dart';

void main() {
  group('createDio', () {
    test('supports zero-arg foundation mode and configured environment', () {
      final unconfigured = createDio();
      expect(unconfigured.options.baseUrl, isEmpty);
      expect(unconfigured.options.headers['Accept'], 'application/json');

      final configured = createDio(
        environment: ApiEnvironmentConfig.stagingDemo(),
      );
      expect(configured.options.baseUrl, 'https://project-kv53.onrender.com');
      expect(configured.options.connectTimeout, const Duration(seconds: 15));
    });
  });

  group('AuthInterceptor', () {
    test(
      'injects Bearer token on protected routes and skips public auth',
      () async {
        final store = InMemorySessionStore()
          ..save(_tokens(accessToken: 'jwt-1', refreshToken: 'refresh-1'));
        final adapter = _StubHttpClientAdapter((RequestOptions options) async {
          return _jsonResponse(<String, Object?>{
            'authHeader': options.headers['Authorization'],
          });
        });

        final dio = createDio(
          environment: ApiEnvironmentConfig.stagingDemo(),
          sessionStore: store,
          httpClientAdapter: adapter,
        );

        final protectedRes = await dio.get<Map<String, dynamic>>(
          ApiEndpoints.authMe,
        );
        expect(protectedRes.data?['authHeader'], 'Bearer jwt-1');

        final loginRes = await dio.post<Map<String, dynamic>>(
          ApiEndpoints.authLogin,
          data: const <String, Object?>{'email': 'a@b.com', 'password': 'x'},
        );
        expect(loginRes.data?['authHeader'], isNull);
      },
    );

    test(
      'coordinates single-flight refresh across concurrent 401 responses',
      () async {
        final store = InMemorySessionStore();
        await store.save(
          _tokens(accessToken: 'expired-jwt', refreshToken: 'refresh-1'),
        );
        final notifier = SessionLifecycleNotifier();
        addTearDown(notifier.dispose);
        final events = <SessionLifecycleEvent>[];
        final sub = notifier.events.listen(events.add);
        addTearDown(sub.cancel);

        var refreshCalls = 0;
        var meCalls = 0;
        var bookingsCalls = 0;

        final adapter = _StubHttpClientAdapter((RequestOptions options) async {
          if (options.uri.path == ApiEndpoints.authRefresh) {
            refreshCalls++;
            await Future<void>.delayed(const Duration(milliseconds: 30));
            expect(
              (options.data as Map<String, dynamic>)['refreshToken'],
              'refresh-1',
            );
            return _jsonResponse(<String, Object?>{
              'userId': 'user-1',
              'accessToken': 'fresh-jwt',
              'expiresAtUtc': DateTime.now()
                  .toUtc()
                  .add(const Duration(minutes: 15))
                  .toIso8601String(),
              'roles': <String>['Patient'],
              'refreshToken': 'refresh-2',
              'refreshTokenExpiresAtUtc': DateTime.now()
                  .toUtc()
                  .add(const Duration(days: 14))
                  .toIso8601String(),
            });
          }

          final auth = options.headers['Authorization'];
          if (options.uri.path == ApiEndpoints.authMe) {
            meCalls++;
            if (auth == 'Bearer expired-jwt') {
              return _jsonResponse(<String, Object?>{
                'message': 'Expired',
              }, statusCode: 401);
            }
            return _jsonResponse(<String, Object?>{'ok': true, 'auth': auth});
          }

          if (options.uri.path == ApiEndpoints.bookingsMine) {
            bookingsCalls++;
            if (auth == 'Bearer expired-jwt') {
              return _jsonResponse(<String, Object?>{
                'message': 'Expired',
              }, statusCode: 401);
            }
            return _jsonResponse(<String, Object?>{'items': <Object?>[]});
          }

          return _jsonResponse(<String, Object?>{}, statusCode: 404);
        });

        final dio = createDio(
          environment: ApiEnvironmentConfig.stagingDemo(),
          sessionStore: store,
          lifecycleNotifier: notifier,
          httpClientAdapter: adapter,
        );

        final results = await Future.wait(<Future<Response<dynamic>>>[
          dio.get<dynamic>(ApiEndpoints.authMe),
          dio.get<dynamic>(ApiEndpoints.bookingsMine),
        ]);

        expect(refreshCalls, 1);
        expect(meCalls, 2);
        expect(bookingsCalls, 2);
        expect(results[0].statusCode, 200);
        expect(results[1].statusCode, 200);
        expect((await store.read())?.accessToken, 'fresh-jwt');
        expect((await store.read())?.refreshToken, 'refresh-2');
        await Future<void>.delayed(Duration.zero);
        expect(events, <SessionLifecycleEvent>[
          SessionLifecycleEvent.refreshed,
        ]);
      },
    );

    test(
      'clears session and notifies sessionExpired when refresh fails',
      () async {
        final store = InMemorySessionStore();
        await store.save(
          _tokens(accessToken: 'expired-jwt', refreshToken: 'revoked-refresh'),
        );
        final notifier = SessionLifecycleNotifier();
        addTearDown(notifier.dispose);
        final events = <SessionLifecycleEvent>[];
        final sub = notifier.events.listen(events.add);
        addTearDown(sub.cancel);

        var refreshCalls = 0;
        final adapter = _StubHttpClientAdapter((RequestOptions options) async {
          if (options.uri.path == ApiEndpoints.authRefresh) {
            refreshCalls++;
            return _jsonResponse(<String, Object?>{
              'message': 'Invalid or expired refresh token.',
            }, statusCode: 401);
          }
          return _jsonResponse(<String, Object?>{
            'message': 'Unauthorized',
          }, statusCode: 401);
        });

        final dio = createDio(
          environment: ApiEnvironmentConfig.stagingDemo(),
          sessionStore: store,
          lifecycleNotifier: notifier,
          httpClientAdapter: adapter,
        );

        await expectLater(
          dio.get<dynamic>(ApiEndpoints.authMe),
          throwsA(
            isA<DioException>().having(
              (DioException e) => e.response?.statusCode,
              'statusCode',
              401,
            ),
          ),
        );

        expect(refreshCalls, 1);
        expect(await store.read(), isNull);
        await Future<void>.delayed(Duration.zero);
        expect(events, <SessionLifecycleEvent>[
          SessionLifecycleEvent.sessionExpired,
        ]);
      },
    );

    test(
      'never refreshes on 403 Forbidden or delete-account 401 reauth_required',
      () async {
        final store = InMemorySessionStore();
        await store.save(
          _tokens(accessToken: 'valid-jwt', refreshToken: 'refresh-1'),
        );
        var refreshCalls = 0;

        final adapter = _StubHttpClientAdapter((RequestOptions options) async {
          if (options.uri.path == ApiEndpoints.authRefresh) {
            refreshCalls++;
            return _jsonResponse(<String, Object?>{});
          }
          if (options.uri.path == ApiEndpoints.nurseMe) {
            return _jsonResponse(<String, Object?>{
              'message': 'Forbidden',
            }, statusCode: 403);
          }
          if (options.uri.path == ApiEndpoints.authDeleteAccount) {
            return _jsonResponse(<String, Object?>{
              'code': 'reauth_required',
              'message': 'Confirm with Google or Apple to delete this account.',
            }, statusCode: 401);
          }
          return _jsonResponse(<String, Object?>{}, statusCode: 404);
        });

        final dio = createDio(
          environment: ApiEnvironmentConfig.stagingDemo(),
          sessionStore: store,
          httpClientAdapter: adapter,
        );

        try {
          await dio.get<dynamic>(ApiEndpoints.nurseMe);
          fail('Expected DioException');
        } on DioException catch (e) {
          final failure = ApiErrorParser.fromDioException(e);
          expect(failure, isA<ForbiddenFailure>());
        }

        try {
          await dio.post<dynamic>(
            ApiEndpoints.authDeleteAccount,
            data: const <String, Object?>{},
          );
          fail('Expected DioException');
        } on DioException catch (e) {
          final failure = ApiErrorParser.fromDioException(e);
          expect(failure, isA<UnauthorizedFailure>());
          expect(failure.serverCode, 'reauth_required');
        }

        expect(refreshCalls, 0);
        expect(await store.read(), isNotNull);
      },
    );
  });

  group('ApiErrorParser', () {
    test('parses code, Identity list errors, ProblemDetails, and 429', () {
      final conflict = ApiErrorParser.fromResponse(
        Response<dynamic>(
          requestOptions: RequestOptions(path: ApiEndpoints.authDeleteAccount),
          statusCode: 409,
          data: const <String, Object?>{
            'code': 'active_bookings',
            'message': 'Cancel open visits first.',
          },
        ),
      );
      expect(conflict, isA<ConflictFailure>());
      expect(conflict.serverCode, 'active_bookings');
      expect(conflict.message, 'Cancel open visits first.');

      final identityValidation = ApiErrorParser.fromResponse(
        Response<dynamic>(
          requestOptions: RequestOptions(
            path: ApiEndpoints.authRegisterPatient,
          ),
          statusCode: 400,
          data: const <String, Object?>{
            'errors': <String>['Password too short.', 'Requires a digit.'],
          },
        ),
      );
      expect(identityValidation, isA<ValidationFailure>());
      expect(
        identityValidation.message,
        'Password too short. Requires a digit.',
      );

      final problemDetails = ApiErrorParser.fromResponse(
        Response<dynamic>(
          requestOptions: RequestOptions(path: ApiEndpoints.bookings),
          statusCode: 400,
          data: const <String, Object?>{
            'title': 'One or more validation errors occurred.',
            'errors': <String, Object?>{
              'Email': <String>['Invalid email format.'],
            },
          },
        ),
      );
      expect(problemDetails, isA<ValidationFailure>());
      expect(problemDetails.fieldErrors['Email'], const <String>[
        'Invalid email format.',
      ]);
      expect(problemDetails.message, 'Invalid email format.');

      final rateLimit = ApiErrorParser.fromResponse(
        Response<dynamic>(
          requestOptions: RequestOptions(path: ApiEndpoints.authLogin),
          statusCode: 429,
          data: null,
        ),
      );
      expect(rateLimit, isA<RateLimitFailure>());
    });

    test(
      'maps timeouts and cancellations to NetworkFailure / CancelledFailure',
      () {
        final req = RequestOptions(path: ApiEndpoints.services);
        expect(
          ApiErrorParser.fromDioException(
            DioException(
              requestOptions: req,
              type: DioExceptionType.connectionTimeout,
            ),
          ),
          isA<NetworkFailure>(),
        );
        expect(
          ApiErrorParser.fromDioException(
            DioException(requestOptions: req, type: DioExceptionType.cancel),
          ),
          isA<CancelledFailure>(),
        );
      },
    );
  });

  group('SafeRetryInterceptor and RedactedLoggingInterceptor', () {
    test(
      'retries transient GET once and never retries POST mutations',
      () async {
        var getAttempts = 0;
        var postAttempts = 0;

        final adapter = _StubHttpClientAdapter((RequestOptions options) async {
          if (options.method == 'GET') {
            getAttempts++;
            if (getAttempts == 1) {
              throw DioException(
                requestOptions: options,
                type: DioExceptionType.connectionError,
              );
            }
            return _jsonResponse(<String, Object?>{'ok': true});
          }
          postAttempts++;
          throw DioException(
            requestOptions: options,
            type: DioExceptionType.connectionError,
          );
        });

        final dio = createDio(
          environment: ApiEnvironmentConfig.stagingDemo(),
          httpClientAdapter: adapter,
          retryDelay: Duration.zero,
        );

        final res = await dio.get<Map<String, dynamic>>(ApiEndpoints.services);
        expect(res.data?['ok'], isTrue);
        expect(getAttempts, 2);

        await expectLater(
          dio.post<dynamic>(
            ApiEndpoints.bookings,
            data: const <String, Object?>{},
          ),
          throwsA(isA<DioException>()),
        );
        expect(postAttempts, 1);
      },
    );

    test(
      'redacts tokens, passwords, and sensitive medical endpoints',
      () async {
        final logs = <String>[];
        final store = InMemorySessionStore()
          ..save(
            _tokens(
              accessToken: 'super-secret-jwt',
              refreshToken: 'secret-ref',
            ),
          );

        final adapter = _StubHttpClientAdapter((RequestOptions options) async {
          return _jsonResponse(<String, Object?>{
            'accessToken': 'new-secret-jwt',
            'careNotes': 'Sensitive medical details',
            'ok': true,
          });
        });

        final dio = createDio(
          environment: ApiEnvironmentConfig.stagingDemo(),
          sessionStore: store,
          httpClientAdapter: adapter,
          logger: logs.add,
        );

        await dio.post<dynamic>(
          ApiEndpoints.authLogin,
          data: const <String, Object?>{
            'email': 'patient@example.com',
            'password': 'MySecretPassword123!',
          },
        );
        await dio.get<dynamic>(ApiEndpoints.prescriptionsMine);

        final joined = logs.join('\n');
        expect(joined, isNot(contains('super-secret-jwt')));
        expect(joined, isNot(contains('new-secret-jwt')));
        expect(joined, isNot(contains('MySecretPassword123!')));
        expect(joined, isNot(contains('patient@example.com')));
        expect(joined, isNot(contains('Sensitive medical details')));
        expect(joined, contains('[REDACTED]'));
        expect(joined, contains('[SENSITIVE PAYLOAD OMITTED]'));
      },
    );
  });
}

SessionTokens _tokens({
  required String accessToken,
  required String refreshToken,
}) {
  final now = DateTime.now().toUtc();
  return SessionTokens(
    userId: 'user-1',
    accessToken: accessToken,
    expiresAtUtc: now.add(const Duration(minutes: 15)),
    refreshToken: refreshToken,
    refreshTokenExpiresAtUtc: now.add(const Duration(days: 14)),
    roles: const <String>['Patient'],
  );
}

ResponseBody _jsonResponse(Object data, {int statusCode = 200}) {
  return ResponseBody.fromString(
    jsonEncode(data),
    statusCode,
    headers: <String, List<String>>{
      Headers.contentTypeHeader: <String>[Headers.jsonContentType],
    },
  );
}

final class _StubHttpClientAdapter implements HttpClientAdapter {
  _StubHttpClientAdapter(this._handler);

  final Future<ResponseBody> Function(RequestOptions options) _handler;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) => _handler(options);

  @override
  void close({bool force = false}) {}
}
