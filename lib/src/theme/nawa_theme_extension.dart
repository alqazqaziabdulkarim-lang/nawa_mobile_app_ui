import 'package:flutter/material.dart';
import 'nawa_brand_config.dart';

/// ThemeExtension exposing NawaBrandColors and brand radius to any widget via BuildContext.
class NawaThemeExtension extends ThemeExtension<NawaThemeExtension> {
  final NawaBrandColors colors;
  final double borderRadius;

  const NawaThemeExtension({
    required this.colors,
    required this.borderRadius,
  });

  @override
  NawaThemeExtension copyWith({
    NawaBrandColors? colors,
    double? borderRadius,
  }) {
    return NawaThemeExtension(
      colors: colors ?? this.colors,
      borderRadius: borderRadius ?? this.borderRadius,
    );
  }

  @override
  NawaThemeExtension lerp(ThemeExtension<NawaThemeExtension>? other, double t) {
    if (other is! NawaThemeExtension) return this;
    return NawaThemeExtension(
      colors: t < 0.5 ? colors : other.colors,
      borderRadius: borderRadius + (other.borderRadius - borderRadius) * t,
    );
  }
}

/// Convenient BuildContext extensions for accessing Nawa Design System tokens.
extension NawaThemeContextX on BuildContext {
  NawaThemeExtension get nawa =>
      Theme.of(this).extension<NawaThemeExtension>() ??
      NawaThemeExtension(
        colors: NawaBrandColors.light(primary: Theme.of(this).colorScheme.primary),
        borderRadius: 12.0,
      );

  NawaBrandColors get nawaColors => nawa.colors;
  TextTheme get nawaText => Theme.of(this).textTheme;
}
