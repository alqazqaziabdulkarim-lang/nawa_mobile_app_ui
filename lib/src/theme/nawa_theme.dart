import 'package:flutter/material.dart';
import '../tokens/nawa_spacing.dart';
import '../tokens/nawa_typography.dart';
import 'nawa_brand_config.dart';
import 'nawa_theme_extension.dart';

/// Builds complete Light and Dark [ThemeData] from a [NawaBrandConfig].
class NawaTheme {
  const NawaTheme._();

  static ThemeData light({NawaBrandConfig? brand}) {
    final config = brand ?? NawaBrandConfig.nawa();
    return _build(config, config.lightColors, Brightness.light);
  }

  static ThemeData dark({NawaBrandConfig? brand}) {
    final config = brand ?? NawaBrandConfig.nawa();
    return _build(config, config.darkColors, Brightness.dark);
  }

  static ThemeData _build(
    NawaBrandConfig config,
    NawaBrandColors colors,
    Brightness brightness,
  ) {
    final radius = BorderRadius.circular(config.borderRadius);
    final textTheme = NawaTypography.buildTextTheme(
      textPrimary: colors.textPrimary,
      textSecondary: colors.textSecondary,
      fontFamily: config.fontFamily,
    );

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      secondary: colors.secondary,
      onSecondary: colors.onSecondary,
      error: colors.error,
      onError: Colors.white,
      surface: colors.surface,
      onSurface: colors.textPrimary,
      surfaceContainerHighest: colors.surfaceVariant,
      outline: colors.border,
    );

    return ThemeData(
      useMaterial3: config.useMaterial3,
      brightness: brightness,
      fontFamily: config.fontFamily,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.background,
      textTheme: textTheme,
      dividerColor: colors.border,
      appBarTheme: AppBarTheme(
        backgroundColor: colors.surface,
        foregroundColor: colors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: true,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: colors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: colors.border),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: NawaSpacing.xl,
            vertical: NawaSpacing.md,
          ),
          shape: RoundedRectangleBorder(borderRadius: radius),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.primary,
          side: BorderSide(color: colors.border),
          padding: const EdgeInsets.symmetric(
            horizontal: NawaSpacing.xl,
            vertical: NawaSpacing.md,
          ),
          shape: RoundedRectangleBorder(borderRadius: radius),
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colors.primary,
          shape: RoundedRectangleBorder(borderRadius: radius),
          textStyle: textTheme.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: NawaSpacing.lg,
          vertical: NawaSpacing.md,
        ),
        border: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: colors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: colors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: colors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: colors.error),
        ),
        hintStyle: textTheme.bodyMedium?.copyWith(color: colors.textSecondary),
      ),
      dividerTheme: DividerThemeData(
        color: colors.border,
        thickness: 1,
        space: 1,
      ),
      extensions: [
        NawaThemeExtension(
          colors: colors,
          borderRadius: config.borderRadius,
        ),
      ],
    );
  }
}
