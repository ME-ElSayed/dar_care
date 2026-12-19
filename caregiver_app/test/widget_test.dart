import 'package:caregiver_app/app/app.dart';
import 'package:caregiver_app/app/di/injection.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('caregiver foundation shell renders', (
    WidgetTester tester,
  ) async {
    configureDependencies();
    await tester.pumpWidget(const CaregiverApp());

    expect(find.text('Caregiver foundation shell'), findsOneWidget);
  });
}
