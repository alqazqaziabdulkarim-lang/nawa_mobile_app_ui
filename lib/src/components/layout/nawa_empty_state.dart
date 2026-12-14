import 'package:flutter/material.dart';
import '../../theme/nawa_theme_extension.dart';
import '../../tokens/nawa_spacing.dart';
import '../buttons/nawa_button.dart';

/// A standardized empty state view with optional action button.
class NawaEmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  const NawaEmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.nawaColors;

    return Center(
      child: Padding(
        padding: NawaSpacing.pagePadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(NawaSpacing.lg),
              decoration: BoxDecoration(
                color: colors.primary.withValues(alpha: 0.10),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 36, color: colors.primary),
            ),
            const SizedBox(height: NawaSpacing.lg),
            Text(
              title,
              textAlign: TextAlign.center,
              style: context.nawaText.titleLarge,
            ),
            if (subtitle != null) ...[
              const SizedBox(height: NawaSpacing.xs),
              Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: context.nawaText.bodyMedium?.copyWith(
                  color: colors.textSecondary,
                ),
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: NawaSpacing.lg),
              NawaButton(
                label: actionLabel!,
                onPressed: onAction,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
