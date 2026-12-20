import 'package:flutter/material.dart';

import '../tokens/custom_colors.dart';
import '../tokens/dar_care_radii.dart';
import '../tokens/dar_care_spacing.dart';
import '../tokens/dar_care_typography.dart';

ThemeData createDarCareTheme({
  required Brightness brightness,
  required CustomColors colors,
}) {
  final colorScheme =
      ColorScheme.fromSeed(
        seedColor: colors.brand,
        brightness: brightness,
      ).copyWith(
        primary: colors.brand,
        onPrimary: colors.paper,
        secondary: colors.green,
        onSecondary: colors.ink,
        surface: colors.paper,
        onSurface: colors.ink,
        error: colors.danger,
        onError: colors.paper,
        outline: colors.line,
      );
  final textTheme = DarCareTypography.textTheme(
    ink: colors.ink,
    muted: colors.muted,
  );
  final fieldBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(DarCareRadii.field),
    borderSide: BorderSide(color: colors.inputBorder, width: 1.5),
  );

  return ThemeData(
    brightness: brightness,
    useMaterial3: true,
    colorScheme: colorScheme,
    extensions: <ThemeExtension<dynamic>>[colors],
    scaffoldBackgroundColor: colors.canvas,
    fontFamily: DarCareTypography.fontFamily,
    textTheme: textTheme,
    iconTheme: IconThemeData(color: colors.ink),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: colors.brand,
        foregroundColor: colors.paper,
        disabledBackgroundColor: colors.blue,
        disabledForegroundColor: colors.muted,
        minimumSize: const Size.fromHeight(54),
        animationDuration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(
          horizontal: DarCareSpacing.lg,
          vertical: 15,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DarCareRadii.button),
        ),
        textStyle: textTheme.labelLarge,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        backgroundColor: colors.paper,
        foregroundColor: colors.brand,
        disabledBackgroundColor: colors.paper,
        disabledForegroundColor: colors.muted,
        minimumSize: const Size.fromHeight(54),
        animationDuration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(
          horizontal: DarCareSpacing.lg,
          vertical: 15,
        ),
        side: BorderSide(color: colors.line),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DarCareRadii.button),
        ),
        textStyle: textTheme.labelLarge,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colors.paper,
      hintStyle: textTheme.bodyLarge?.copyWith(color: colors.muted),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: DarCareSpacing.lg,
        vertical: 15,
      ),
      errorStyle: textTheme.bodySmall?.copyWith(color: colors.danger),
      border: fieldBorder,
      enabledBorder: fieldBorder,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DarCareRadii.field),
        borderSide: BorderSide(color: colors.brand, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DarCareRadii.field),
        borderSide: BorderSide(color: colors.danger, width: 2),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DarCareRadii.field),
        borderSide: BorderSide(color: colors.danger, width: 2),
      ),
    ),
  );
}
