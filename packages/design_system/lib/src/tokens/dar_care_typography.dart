import 'package:flutter/material.dart';

abstract final class DarCareTypography {
  static const String fontFamily = 'Readex Pro';

  static TextTheme textTheme({required Color ink, required Color muted}) {
    return TextTheme(
      displayLarge: _style(ink, 28, 40 / 28, FontWeight.w700),
      displayMedium: _style(ink, 28, 1.3, FontWeight.w700),
      displaySmall: _style(ink, 24, 1.34, FontWeight.w600),
      headlineLarge: _style(ink, 24, 1.34, FontWeight.w600),
      headlineMedium: _style(ink, 21, 30 / 21, FontWeight.w600),
      headlineSmall: _style(ink, 20, 1.4, FontWeight.w600),
      titleLarge: _style(ink, 20, 1.4, FontWeight.w600),
      titleMedium: _style(ink, 16, 1.5, FontWeight.w600),
      titleSmall: _style(ink, 14, 1.5, FontWeight.w500),
      bodyLarge: _style(ink, 16, 1.5),
      bodyMedium: _style(muted, 16, 1.5),
      bodySmall: _style(muted, 14, 1.5),
      labelLarge: _style(ink, 16, 1.5, FontWeight.w600),
      labelMedium: _style(ink, 13, 20 / 13, FontWeight.w500),
      labelSmall: _style(muted, 12, 1.5, FontWeight.w500),
    );
  }

  static TextStyle statusTitle({required Color color, required bool warning}) {
    final fontSize = warning ? 27.0 : 23.0;
    return _style(color, fontSize, 29 / fontSize, FontWeight.w700);
  }

  static TextStyle _style(
    Color color,
    double fontSize,
    double height, [
    FontWeight fontWeight = FontWeight.w400,
  ]) {
    return TextStyle(
      fontFamily: fontFamily,
      color: color,
      fontSize: fontSize,
      height: height,
      fontWeight: fontWeight,
      fontVariations: <FontVariation>[
        const FontVariation('HEXP', 0),
        FontVariation('wght', fontWeight.value.toDouble()),
      ],
    );
  }
}
