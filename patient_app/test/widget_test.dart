import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patient_app/app/app.dart';
import 'package:patient_app/app/di/injection.dart';

void main() {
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
