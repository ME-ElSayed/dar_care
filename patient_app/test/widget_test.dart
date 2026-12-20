import 'package:app_core/app_core.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patient_app/app/app.dart';
import 'package:patient_app/app/di/injection.dart';

void main() {
  setUp(() async {
    await getIt.reset();
  });

  test('configures Dio with the provided API environment', () {
    configureDependencies(apiEnvironment: ApiEnvironmentConfig.stagingDemo());

    expect(getIt<Dio>().options.baseUrl, 'https://project-kv53.onrender.com');
  });

  testWidgets('patient app renders in English', (WidgetTester tester) async {
    configureDependencies();
    await tester.pumpWidget(const PatientApp(locale: Locale('en')));

    expect(find.text('Patient app foundation'), findsOneWidget);
  });

  testWidgets('patient app renders Arabic with RTL direction', (
    WidgetTester tester,
  ) async {
    configureDependencies();
    await tester.pumpWidget(const PatientApp(locale: Locale('ar')));

    final Finder message = find.text('تطبيق المريض');
    expect(message, findsOneWidget);
    expect(Directionality.of(tester.element(message)), TextDirection.rtl);
  });
}
