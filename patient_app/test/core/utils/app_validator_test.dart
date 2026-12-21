import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:patient_app/core/utils/app_validator.dart';
import 'package:patient_app/l10n/generated/app_localizations.dart';

void main() {
  late AppLocalizations en;
  late AppLocalizations ar;

  setUpAll(() {
    en = lookupAppLocalizations(const Locale('en'));
    ar = lookupAppLocalizations(const Locale('ar'));
  });

  group('AppValidator', () {
    test('validates required fields in English and Arabic', () {
      expect(
        AppValidator.validate(
          value: '   ',
          type: ValidationType.email,
          strings: en,
        ),
        en.validationRequired,
      );
      expect(
        AppValidator.validate(
          value: null,
          type: ValidationType.email,
          strings: ar,
        ),
        ar.validationRequired,
      );
    });

    test('validates email addresses', () {
      expect(
        AppValidator.validate(
          value: 'patient@darcare.example',
          type: ValidationType.email,
          strings: en,
        ),
        isNull,
      );
      expect(
        AppValidator.validate(
          value: 'not-an-email',
          type: ValidationType.email,
          strings: en,
        ),
        en.validationInvalidEmail,
      );
    });

    test('enforces backend 12..128 password policy', () {
      expect(
        AppValidator.validate(
          value: 'Short1!a',
          type: ValidationType.password,
          strings: en,
        ),
        en.validationMinLength(12),
      );
      expect(
        AppValidator.validate(
          value: 'alllowercase1!',
          type: ValidationType.password,
          strings: en,
        ),
        en.validationPasswordUppercase,
      );
      expect(
        AppValidator.validate(
          value: 'ALLUPPERCASE1!',
          type: ValidationType.password,
          strings: en,
        ),
        en.validationPasswordLowercase,
      );
      expect(
        AppValidator.validate(
          value: 'NoDigitsHere!!',
          type: ValidationType.password,
          strings: en,
        ),
        en.validationPasswordDigit,
      );
      expect(
        AppValidator.validate(
          value: 'NoSpecialChar12',
          type: ValidationType.password,
          strings: en,
        ),
        en.validationPasswordSpecialChar,
      );
      expect(
        AppValidator.validate(
          value: 'ValidPassw0rd!',
          type: ValidationType.password,
          strings: en,
        ),
        isNull,
      );
      expect(
        AppValidator.validate(
          value: 'A1!a${'x' * 125}',
          type: ValidationType.password,
          strings: en,
        ),
        en.validationMaxLength(128),
      );
    });

    test('validates confirmPassword matching', () {
      expect(
        AppValidator.validate(
          value: 'ValidPassw0rd!',
          type: ValidationType.confirmPassword,
          matchWith: 'Different123!',
          strings: en,
        ),
        en.validationPasswordsDoNotMatch,
      );
      expect(
        AppValidator.validate(
          value: 'ValidPassw0rd!',
          type: ValidationType.confirmPassword,
          matchWith: 'ValidPassw0rd!',
          strings: en,
        ),
        isNull,
      );
    });

    test('validates Arabic and Latin full names, phone numbers, and OTP', () {
      expect(
        AppValidator.validate(
          value: 'سارة محمد',
          type: ValidationType.fullName,
          strings: ar,
        ),
        isNull,
      );
      expect(
        AppValidator.validate(
          value: 'Sara123',
          type: ValidationType.fullName,
          strings: en,
        ),
        en.validationInvalidName,
      );
      expect(
        AppValidator.validate(
          value: '+20 100 123 4567',
          type: ValidationType.phoneNumber,
          strings: en,
        ),
        isNull,
      );
      expect(
        AppValidator.validate(
          value: '123',
          type: ValidationType.phoneNumber,
          strings: en,
        ),
        en.validationInvalidPhone,
      );
      expect(
        AppValidator.validate(
          value: 'A1B2C3',
          type: ValidationType.otpCode,
          strings: en,
        ),
        isNull,
      );
      expect(
        AppValidator.validate(
          value: '12345',
          type: ValidationType.otpCode,
          strings: en,
        ),
        en.validationInvalidCode,
      );
    });
  });
}
