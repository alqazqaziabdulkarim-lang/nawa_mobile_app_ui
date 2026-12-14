import 'package:flutter/material.dart';
import '../theme/nawa_brand_config.dart';
import '../theme/nawa_theme_extension.dart';

/// Convenient BuildContext extensions for accessing Nawa Design System tokens.
extension NawaContextX on BuildContext {
  NawaThemeExtension get nawa =>
      Theme.of(this).extension<NawaThemeExtension>() ??
      NawaThemeExtension(
        colors: NawaBrandColors.light(primary: Theme.of(this).colorScheme.primary),
        borderRadius: 12.0,
      );

  NawaBrandColors get nawaColors => nawa.colors;
  TextTheme get nawaText => Theme.of(this).textTheme;
}
