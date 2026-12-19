import 'package:flutter/widgets.dart';
import 'package:patient_app/app/app.dart';
import 'package:patient_app/app/di/injection.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  runApp(const PatientApp());
}
