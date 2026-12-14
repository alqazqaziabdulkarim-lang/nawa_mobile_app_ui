import 'package:flutter/material.dart';
import '../../theme/nawa_theme_extension.dart';
import '../../tokens/nawa_radius.dart';
import '../../tokens/nawa_spacing.dart';

/// Helper for showing consistent, theme-aware modal bottom sheets.
class NawaBottomSheet {
  const NawaBottomSheet._();

  static Future<T?> show<T>(
    BuildContext context, {
    required Widget child,
    String? title,
    bool isScrollControlled = true,
  }) {
    final colors = context.nawaColors;

    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: isScrollControlled,
      backgroundColor: colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(NawaRadius.xl),
        ),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            left: NawaSpacing.lg,
            right: NawaSpacing.lg,
            top: NawaSpacing.md,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + NawaSpacing.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colors.border,
                    borderRadius: BorderRadius.circular(NawaRadius.full),
                  ),
                ),
              ),
              if (title != null) ...[
                const SizedBox(height: NawaSpacing.md),
                Text(title, style: context.nawaText.titleLarge),
                const SizedBox(height: NawaSpacing.md),
              ] else
                const SizedBox(height: NawaSpacing.md),
              child,
            ],
          ),
        ),
      ),
    );
  }
}
