import 'package:flutter/material.dart';
import '../../theme/nawa_theme_extension.dart';
import '../../tokens/nawa_radius.dart';
import '../../tokens/nawa_spacing.dart';

enum NawaSnackbarTone { info, success, warning, error }

/// Helper for showing consistent, theme-aware snackbars.
class NawaSnackbar {
  const NawaSnackbar._();

  static void show(
    BuildContext context, {
    required String message,
    NawaSnackbarTone tone = NawaSnackbarTone.info,
    Duration duration = const Duration(seconds: 3),
  }) {
    final colors = context.nawaColors;
    final Color bg = switch (tone) {
      NawaSnackbarTone.info => colors.info,
      NawaSnackbarTone.success => colors.success,
      NawaSnackbarTone.warning => colors.warning,
      NawaSnackbarTone.error => colors.error,
    };

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: context.nawaText.bodyMedium?.copyWith(color: Colors.white),
          ),
          backgroundColor: bg,
          behavior: SnackBarBehavior.floating,
          margin: NawaSpacing.pagePadding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(NawaRadius.md),
          ),
          duration: duration,
        ),
      );
  }
}
