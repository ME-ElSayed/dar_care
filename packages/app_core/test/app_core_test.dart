import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Result and AppFailure', () {
    test('fold and map transform Success and preserve FailureResult', () {
      const ok = Success<int>(21);
      final doubled = ok.map((int v) => v * 2);

      expect(doubled.isSuccess, isTrue);
      expect(doubled.valueOrNull, 42);
      expect(
        doubled.fold(
          onSuccess: (int v) => 'ok:$v',
          onFailure: (AppFailure f) => f.message,
        ),
        'ok:42',
      );

      const err = FailureResult<int>(
        ConflictFailure(
          message: 'Cancel active visits first.',
          serverCode: 'active_bookings',
        ),
      );
      final mappedErr = err.map((int v) => v.toString());

      expect(mappedErr.isFailure, isTrue);
      expect(mappedErr.failureOrNull?.serverCode, 'active_bookings');
      expect(mappedErr.failureOrNull?.statusCode, 409);
    });
  });

  group('ApiEnvironmentConfig', () {
    test('allows local HTTP only for dev loopback/emulator hosts', () {
      final dev = ApiEnvironmentConfig.localDev();
      expect(dev.baseUrl, 'http://10.0.2.2:5208');

      final staging = ApiEnvironmentConfig.stagingDemo();
      expect(staging.baseUrl, 'https://project-kv53.onrender.com');

      expect(
        () => ApiEnvironmentConfig(
          flavor: AppFlavor.staging,
          baseUrl: 'http://10.0.2.2:5208',
        ),
        throwsArgumentError,
      );
      expect(
        () => ApiEnvironmentConfig(
          flavor: AppFlavor.prod,
          baseUrl: 'http://api.darecare.example',
        ),
        throwsArgumentError,
      );
    });

    test('normalizes trailing slash and rejects queries', () {
      final prod = ApiEnvironmentConfig(
        flavor: AppFlavor.prod,
        baseUrl: 'https://api.darecare.example/',
      );
      expect(prod.baseUrl, 'https://api.darecare.example');

      expect(
        () => ApiEnvironmentConfig(
          flavor: AppFlavor.prod,
          baseUrl: 'https://api.darecare.example?foo=bar',
        ),
        throwsArgumentError,
      );
    });
  });

  group('SessionTokens and InMemorySessionStore', () {
    test('detects expiry with clock skew and persists in memory', () async {
      final now = DateTime.utc(2026, 12, 20, 12, 0);
      final tokens = SessionTokens(
        userId: 'user-1',
        accessToken: 'jwt',
        expiresAtUtc: now.add(const Duration(seconds: 20)),
        refreshToken: 'refresh-token-value',
        refreshTokenExpiresAtUtc: now.add(const Duration(days: 14)),
        roles: const <String>['Patient'],
      );

      expect(tokens.isAccessTokenExpired(nowUtc: now), isTrue);
      expect(
        tokens.isAccessTokenExpired(nowUtc: now, clockSkew: Duration.zero),
        isFalse,
      );
      expect(tokens.isRefreshTokenExpired(nowUtc: now), isFalse);

      final store = InMemorySessionStore();
      await store.save(tokens);
      expect(await store.read(), tokens);
      await store.clear();
      expect(await store.read(), isNull);
    });
  });

  group('SensitiveRedactor', () {
    test('masks headers, passwords, tokens, OTPs, and private text', () {
      final headers = SensitiveRedactor.redactHeaders(<String, Object?>{
        'Authorization': 'Bearer secret.jwt.token',
        'Accept': 'application/json',
      });
      expect(headers['Authorization'], SensitiveRedactor.redactedValue);
      expect(headers['Accept'], 'application/json');

      final payload =
          SensitiveRedactor.redactValue(<String, Object?>{
                'email': 'patient@example.com',
                'password': 'SuperSecretPassword123!',
                'refreshToken': 'opaque-refresh',
                'nested': <String, Object?>{
                  'code': '123456',
                  'careNotes': 'Private health note',
                  'page': 1,
                },
              })!
              as Map<String, Object?>;

      expect(payload['email'], SensitiveRedactor.redactedValue);
      expect(payload['password'], SensitiveRedactor.redactedValue);
      expect(payload['refreshToken'], SensitiveRedactor.redactedValue);
      final nested = payload['nested']! as Map<String, Object?>;
      expect(nested['code'], SensitiveRedactor.redactedValue);
      expect(nested['careNotes'], SensitiveRedactor.redactedValue);
      expect(nested['page'], 1);
    });
  });

  group('AppLogger', () {
    test('redacts inline Bearer tokens, sensitive data maps, and errors', () {
      final captured = <String>[];

      AppLogger.log(
        'Request failed with Bearer secret.jwt.token',
        data: <String, Object?>{
          'password': 'SecretPassword123!',
          'otp': '123456',
          'page': 2,
        },
        error: Exception('Bearer another.token.value'),
        sink: captured.add,
      );

      expect(captured, hasLength(1));
      final entry = captured.single;
      expect(entry, isNot(contains('secret.jwt.token')));
      expect(entry, isNot(contains('SecretPassword123!')));
      expect(entry, isNot(contains('123456')));
      expect(entry, isNot(contains('another.token.value')));
      expect(entry, contains('Bearer ${SensitiveRedactor.redactedValue}'));
      expect(entry, contains('page: 2'));
    });
  });
}
