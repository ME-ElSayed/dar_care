import 'package:app_core/app_core.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:patient_app/app/app.dart';
import 'package:patient_app/app/di/injection.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');

  final apiBaseUrl = dotenv.env['API_BASE_URL'];
  if (apiBaseUrl == null || apiBaseUrl.trim().isEmpty) {
    throw StateError('API_BASE_URL must be set in patient_app/.env.');
  }

  configureDependencies(
    apiEnvironment: ApiEnvironmentConfig(
      flavor: AppFlavor.dev,
      baseUrl: apiBaseUrl,
    ),
  );
  runApp(const PatientApp());
}
