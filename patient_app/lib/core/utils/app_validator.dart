import 'package:patient_app/l10n/generated/app_localizations.dart';

/// Field validation categories supported by [AppValidator].
enum ValidationType {
  fullName,
  email,
  password,
  confirmPassword,
  phoneNumber,
  otpCode,
}

/// Localized form field validator aligned with Dar Care backend contracts.
abstract final class AppValidator {
  /// Minimum password length enforced by `Program.cs` (`12..128` chars).
  static const int passwordMinLength = 12;

  /// Maximum password length enforced by `Program.cs`.
  static const int passwordMaxLength = 128;

  static final RegExp _nameRegex = RegExp(
    r"^\p{L}+([-'’]\p{L}+)*(?: \p{L}+([-'’]\p{L}+)*)*$",
    unicode: true,
  );
  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  static final RegExp _phoneRegex = RegExp(r'^\+?[0-9]{7,15}$');
  static final RegExp _otpRegex = RegExp(r'^[A-Za-z0-9]{6}$');

  /// Validates [value] according to [type] and returns a localized message
  /// from [strings], or `null` when valid.
  static String? validate({
    required String? value,
    required ValidationType type,
    required AppLocalizations strings,
    int? min,
    int? max,
    String? matchWith,
  }) {
    final raw = value ?? '';
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return strings.validationRequired;
    }

    final isSecret =
        type == ValidationType.password ||
        type == ValidationType.confirmPassword;
    final candidate = isSecret ? raw : trimmed;

    final effectiveMin =
        min ?? (type == ValidationType.password ? passwordMinLength : null);
    final effectiveMax =
        max ?? (type == ValidationType.password ? passwordMaxLength : null);

    if (type != ValidationType.email &&
        type != ValidationType.phoneNumber &&
        type != ValidationType.otpCode) {
      if (effectiveMin != null && candidate.length < effectiveMin) {
        return strings.validationMinLength(effectiveMin);
      }
      if (effectiveMax != null && candidate.length > effectiveMax) {
        return strings.validationMaxLength(effectiveMax);
      }
    }

    switch (type) {
      case ValidationType.email:
        if (!_emailRegex.hasMatch(candidate)) {
          return strings.validationInvalidEmail;
        }
      case ValidationType.password:
        if (!candidate.contains(RegExp(r'[A-Z]'))) {
          return strings.validationPasswordUppercase;
        }
        if (!candidate.contains(RegExp(r'[a-z]'))) {
          return strings.validationPasswordLowercase;
        }
        if (!candidate.contains(RegExp(r'[0-9]'))) {
          return strings.validationPasswordDigit;
        }
        if (!candidate.contains(RegExp(r'[^a-zA-Z0-9]'))) {
          return strings.validationPasswordSpecialChar;
        }
      case ValidationType.confirmPassword:
        if (matchWith == null || candidate != matchWith) {
          return strings.validationPasswordsDoNotMatch;
        }
      case ValidationType.fullName:
        if (!_nameRegex.hasMatch(candidate)) {
          return strings.validationInvalidName;
        }
      case ValidationType.phoneNumber:
        final compact = candidate.replaceAll(RegExp(r'[\s\-()]'), '');
        if (!_phoneRegex.hasMatch(compact)) {
          return strings.validationInvalidPhone;
        }
      case ValidationType.otpCode:
        if (!_otpRegex.hasMatch(candidate)) {
          return strings.validationInvalidCode;
        }
    }

    return null;
  }
}
