import 'dart:io';

import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patient_app/core/utils/internet_connection_helper.dart';

void main() {
  group('InternetConnectionHelper', () {
    test('returns Success when network probe succeeds', () async {
      final result = await checkInternetConnection(probe: () async => true);

      expect(result.isSuccess, isTrue);
    });

    test('returns NetworkFailure when network probe returns false', () async {
      final result = await checkInternetConnection(probe: () async => false);

      expect(result.isFailure, isTrue);
      expect(result.failureOrNull, isA<NetworkFailure>());
    });

    test('returns NetworkFailure when network probe throws', () async {
      final result = await checkInternetConnection(
        probe: () async => throw const SocketException('Network unreachable'),
      );

      expect(result.isFailure, isTrue);
      expect(result.failureOrNull, isA<NetworkFailure>());
      expect(result.failureOrNull?.message, contains('SocketException'));
    });
  });
}
