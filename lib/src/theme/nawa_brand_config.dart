import 'package:flutter/material.dart';

/// Semantic color palette for a single brightness mode (Light or Dark).
/// Each app provides its own brand colors; all Nawa UI components adapt automatically.
@immutable
class NawaBrandColors {
  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color onSecondary;
  final Color background;
  final Color surface;
  final Color surfaceVariant;
  final Color textPrimary;
  final Color textSecondary;
  final Color border;
  final Color success;
  final Color warning;
  final Color error;
  final Color info;

  const NawaBrandColors({
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.onSecondary,
    required this.background,
    required this.surface,
    required this.surfaceVariant,
    required this.textPrimary,
    required this.textSecondary,
    required this.border,
    required this.success,
    required this.warning,
    required this.error,
    required this.info,
  });

  /// Creates a Light Mode palette with sensible neutral & semantic defaults.
  factory NawaBrandColors.light({
    required Color primary,
    Color onPrimary = Colors.white,
    Color? secondary,
    Color onSecondary = Colors.white,
    Color background = const Color(0xFFF6F7F9),
    Color surface = Colors.white,
    Color surfaceVariant = const Color(0xFFF0F2F5),
    Color textPrimary = const Color(0xFF1C1E21),
    Color textSecondary = const Color(0xFF65676B),
    Color border = const Color(0xFFDADDE1),
    Color success = const Color(0xFF16A34A),
    Color warning = const Color(0xFFD97706),
    Color error = const Color(0xFFDC2626),
    Color info = const Color(0xFF2563EB),
  }) {
    return NawaBrandColors(
      primary: primary,
      onPrimary: onPrimary,
      secondary: secondary ?? primary,
      onSecondary: onSecondary,
      background: background,
      surface: surface,
      surfaceVariant: surfaceVariant,
      textPrimary: textPrimary,
      textSecondary: textSecondary,
      border: border,
      success: success,
      warning: warning,
      error: error,
      info: info,
    );
  }

  /// Creates a Dark Mode palette with sensible neutral & semantic defaults.
  factory NawaBrandColors.dark({
    required Color primary,
    Color onPrimary = Colors.white,
    Color? secondary,
    Color onSecondary = Colors.white,
    Color background = const Color(0xFF0F1216),
    Color surface = const Color(0xFF181C22),
    Color surfaceVariant = const Color(0xFF222730),
    Color textPrimary = const Color(0xFFF3F4F6),
    Color textSecondary = const Color(0xFF9CA3AF),
    Color border = const Color(0xFF2D333E),
    Color success = const Color(0xFF22C55E),
    Color warning = const Color(0xFFF59E0B),
    Color error = const Color(0xFFEF4444),
    Color info = const Color(0xFF3B82F6),
  }) {
    return NawaBrandColors(
      primary: primary,
      onPrimary: onPrimary,
      secondary: secondary ?? primary,
      onSecondary: onSecondary,
      background: background,
      surface: surface,
      surfaceVariant: surfaceVariant,
      textPrimary: textPrimary,
      textSecondary: textSecondary,
      border: border,
      success: success,
      warning: warning,
      error: error,
      info: info,
    );
  }

  NawaBrandColors copyWith({
    Color? primary,
    Color? onPrimary,
    Color? secondary,
    Color? onSecondary,
    Color? background,
    Color? surface,
    Color? surfaceVariant,
    Color? textPrimary,
    Color? textSecondary,
    Color? border,
    Color? success,
    Color? warning,
    Color? error,
    Color? info,
  }) {
    return NawaBrandColors(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      secondary: secondary ?? this.secondary,
      onSecondary: onSecondary ?? this.onSecondary,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      border: border ?? this.border,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      error: error ?? this.error,
      info: info ?? this.info,
    );
  }
}

/// Top-level brand configuration passed by any host application.
@immutable
class NawaBrandConfig {
  final NawaBrandColors lightColors;
  final NawaBrandColors darkColors;
  final String? fontFamily;
  final double borderRadius;
  final bool useMaterial3;

  const NawaBrandConfig({
    required this.lightColors,
    NawaBrandColors? darkColors,
    this.fontFamily,
    this.borderRadius = 12.0,
    this.useMaterial3 = true,
  }) : darkColors = darkColors ?? lightColors;

  /// Default Nawa brand configuration.
  factory NawaBrandConfig.nawa() => NawaBrandConfig(
        lightColors: NawaBrandColors.light(
          primary: const Color(0xFF146847),
          secondary: const Color(0xFF4CAF85),
        ),
        darkColors: NawaBrandColors.dark(
          primary: const Color(0xFF2ECC71),
          secondary: const Color(0xFF4CAF85),
        ),
      );
}
