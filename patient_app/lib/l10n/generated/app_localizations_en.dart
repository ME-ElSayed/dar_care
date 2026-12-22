// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Dar Care Patient';

  @override
  String get foundationMessage => 'Patient app foundation';

  @override
  String get splashTravelMessage => 'Care is on its way to you…';

  @override
  String get splashAtDoorMessage => 'We\'re at your door';

  @override
  String get splashBrandName => 'Dar Care';

  @override
  String get splashBrandTagline => 'Care comes to your door';

  @override
  String get splashWelcomeTitle => 'Welcome';

  @override
  String get splashWelcomeSubtitle => 'Make yourself at home';

  @override
  String get validationRequired => 'This field is required.';

  @override
  String validationMinLength(int min) {
    return 'Must be at least $min characters.';
  }

  @override
  String validationMaxLength(int max) {
    return 'Must be at most $max characters.';
  }

  @override
  String get validationInvalidEmail => 'Enter a valid email address.';

  @override
  String get validationPasswordUppercase =>
      'Password must contain at least one uppercase letter.';

  @override
  String get validationPasswordLowercase =>
      'Password must contain at least one lowercase letter.';

  @override
  String get validationPasswordDigit =>
      'Password must contain at least one number.';

  @override
  String get validationPasswordSpecialChar =>
      'Password must contain at least one special character.';

  @override
  String get validationPasswordsDoNotMatch => 'Passwords do not match.';

  @override
  String get validationInvalidName => 'Enter a valid full name.';

  @override
  String get validationInvalidPhone => 'Enter a valid phone number.';

  @override
  String get validationInvalidCode => 'Enter a valid 6-character code.';
}
