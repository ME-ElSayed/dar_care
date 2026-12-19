import 'package:caregiver_app/app/app.dart';
import 'package:caregiver_app/app/di/injection.dart';
import 'package:flutter/widgets.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  runApp(const CaregiverApp());
}
