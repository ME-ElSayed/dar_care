import 'package:caregiver_app/app/app.dart';
import 'package:caregiver_app/app/di/injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('caregiver foundation shell renders', (
    WidgetTester tester,
  ) async {
    configureDependencies();
    await tester.pumpWidget(const CaregiverApp(locale: Locale('en')));

    expect(find.text('Caregiver foundation shell'), findsOneWidget);
  });

  testWidgets('caregiver app renders Arabic with RTL direction', (
    WidgetTester tester,
  ) async {
    configureDependencies();
    await tester.pumpWidget(const CaregiverApp(locale: Locale('ar')));

    final Finder message = find.text('واجهة مقدم الرعاية');
    expect(message, findsOneWidget);
    expect(Directionality.of(tester.element(message)), TextDirection.rtl);
  });
}
