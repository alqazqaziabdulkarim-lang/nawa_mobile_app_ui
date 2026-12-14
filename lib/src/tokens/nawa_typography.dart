import 'package:flutter/material.dart';

/// Typography scale builder for Nawa UI.
class NawaTypography {
  const NawaTypography._();

  static TextTheme buildTextTheme({
    required Color textPrimary,
    required Color textSecondary,
    String? fontFamily,
  }) {
    TextStyle base(double size, FontWeight weight, Color color, {double? height}) {
      return TextStyle(
        fontFamily: fontFamily,
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
      );
    }

    return TextTheme(
      displayLarge: base(32, FontWeight.w700, textPrimary, height: 1.25),
      displayMedium: base(28, FontWeight.w700, textPrimary, height: 1.25),
      headlineLarge: base(24, FontWeight.w700, textPrimary, height: 1.3),
      headlineMedium: base(20, FontWeight.w700, textPrimary, height: 1.3),
      headlineSmall: base(18, FontWeight.w600, textPrimary, height: 1.35),
      titleLarge: base(16, FontWeight.w600, textPrimary, height: 1.4),
      titleMedium: base(15, FontWeight.w600, textPrimary, height: 1.4),
      titleSmall: base(14, FontWeight.w600, textPrimary, height: 1.4),
      bodyLarge: base(16, FontWeight.w400, textPrimary, height: 1.5),
      bodyMedium: base(14, FontWeight.w400, textPrimary, height: 1.5),
      bodySmall: base(12, FontWeight.w400, textSecondary, height: 1.45),
      labelLarge: base(14, FontWeight.w600, textPrimary, height: 1.2),
      labelMedium: base(12, FontWeight.w500, textSecondary, height: 1.2),
      labelSmall: base(11, FontWeight.w500, textSecondary, height: 1.2),
    );
  }
}
