import 'package:flutter/material.dart';
import '../components/feedback/nawa_snackbar.dart';
import '../theme/nawa_brand_config.dart';
import '../theme/nawa_theme_extension.dart';

/// Convenient BuildContext extensions for accessing Nawa Design System tokens
/// and one-line feedback helpers.
extension NawaContextX on BuildContext {
  NawaThemeExtension get nawa =>
      Theme.of(this).extension<NawaThemeExtension>() ??
      NawaThemeExtension(
        colors: NawaBrandColors.light(primary: Theme.of(this).colorScheme.primary),
        borderRadius: 12.0,
      );

  NawaBrandColors get nawaColors => nawa.colors;
  TextTheme get nawaText => Theme.of(this).textTheme;

  void showNawaSuccess(String message) =>
      NawaSnackbar.show(this, message: message, tone: NawaSnackbarTone.success);

  void showNawaError(String message) =>
      NawaSnackbar.show(this, message: message, tone: NawaSnackbarTone.error);

  void showNawaInfo(String message) =>
      NawaSnackbar.show(this, message: message, tone: NawaSnackbarTone.info);
}
