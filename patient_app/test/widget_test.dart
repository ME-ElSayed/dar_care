import 'package:flutter_test/flutter_test.dart';
import 'package:patient_app/app/app.dart';
import 'package:patient_app/app/di/injection.dart';

void main() {
  testWidgets('patient foundation app renders', (WidgetTester tester) async {
    configureDependencies();
    await tester.pumpWidget(const PatientApp());

    expect(find.text('Patient app foundation'), findsOneWidget);
  });
}
