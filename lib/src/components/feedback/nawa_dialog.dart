import 'package:flutter/material.dart';
import '../../localization/nawa_labels.dart';
import '../../theme/nawa_theme_extension.dart';
import '../../tokens/nawa_spacing.dart';
import '../buttons/nawa_button.dart';

/// Helper for showing consistent, theme-aware confirmation dialogs.
class NawaDialog {
  const NawaDialog._();

  static Future<bool?> confirm(
    BuildContext context, {
    required String title,
    required String message,
    String? confirmLabel,
    String? cancelLabel,
    bool isDanger = false,
    NawaLabels labels = const NawaLabels(),
  }) {
    final colors = context.nawaColors;
    final radius = BorderRadius.circular(context.nawa.borderRadius);

    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: colors.surface,
        shape: RoundedRectangleBorder(borderRadius: radius),
        title: Text(title, style: context.nawaText.titleLarge),
        content: Text(
          message,
          style: context.nawaText.bodyMedium?.copyWith(
            color: colors.textSecondary,
          ),
        ),
        actionsPadding: const EdgeInsets.fromLTRB(
          NawaSpacing.lg,
          0,
          NawaSpacing.lg,
          NawaSpacing.lg,
        ),
        actions: [
          NawaButton(
            label: cancelLabel ?? labels.cancel,
            variant: NawaButtonVariant.outline,
            onPressed: () => Navigator.of(ctx).pop(false),
          ),
          NawaButton(
            label: confirmLabel ?? labels.confirm,
            variant: isDanger
                ? NawaButtonVariant.danger
                : NawaButtonVariant.primary,
            onPressed: () => Navigator.of(ctx).pop(true),
          ),
        ],
      ),
    );
  }
}
