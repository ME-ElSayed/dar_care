// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'دار كير للمريض';

  @override
  String get foundationMessage => 'تطبيق المريض';

  @override
  String get splashTravelMessage => 'الرعاية في الطريق ليك…';

  @override
  String get splashAtDoorMessage => 'وصلنا لحدّ بابك';

  @override
  String get splashBrandName => 'دار كير';

  @override
  String get splashBrandTagline => 'الرعاية تيجي لحدّ بابك';

  @override
  String get splashWelcomeTitle => 'أهلًا بيك';

  @override
  String get splashWelcomeSubtitle => 'البيت بيتك';

  @override
  String get validationRequired => 'هذا الحقل مطلوب.';

  @override
  String validationMinLength(int min) {
    return 'يجب أن يحتوي على $min أحرف على الأقل.';
  }

  @override
  String validationMaxLength(int max) {
    return 'يجب ألا يتجاوز $max حرفاً.';
  }

  @override
  String get validationInvalidEmail => 'أدخل بريداً إلكترونياً صحيحاً.';

  @override
  String get validationPasswordUppercase =>
      'يجب أن تحتوي كلمة المرور على حرف كبير واحد على الأقل.';

  @override
  String get validationPasswordLowercase =>
      'يجب أن تحتوي كلمة المرور على حرف صغير واحد على الأقل.';

  @override
  String get validationPasswordDigit =>
      'يجب أن تحتوي كلمة المرور على رقم واحد على الأقل.';

  @override
  String get validationPasswordSpecialChar =>
      'يجب أن تحتوي كلمة المرور على رمز خاص واحد على الأقل.';

  @override
  String get validationPasswordsDoNotMatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String get validationInvalidName => 'أدخل اسماً كاملاً صحيحاً.';

  @override
  String get validationInvalidPhone => 'أدخل رقم هاتف صحيحاً.';

  @override
  String get validationInvalidCode => 'أدخل رمزاً صحيحاً مكوّناً من 6 أحرف.';
}
