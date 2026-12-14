import 'package:flutter/material.dart';
import '../../theme/nawa_theme_extension.dart';
import '../../tokens/nawa_radius.dart';
import '../../tokens/nawa_spacing.dart';

enum NawaBadgeTone { neutral, primary, success, warning, error, info }

/// A compact semantic status badge.
class NawaBadge extends StatelessWidget {
  final String label;
  final NawaBadgeTone tone;
  final IconData? icon;

  const NawaBadge({
    super.key,
    required this.label,
    this.tone = NawaBadgeTone.neutral,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.nawaColors;

    final Color fg = switch (tone) {
      NawaBadgeTone.neutral => colors.textSecondary,
      NawaBadgeTone.primary => colors.primary,
      NawaBadgeTone.success => colors.success,
      NawaBadgeTone.warning => colors.warning,
      NawaBadgeTone.error => colors.error,
      NawaBadgeTone.info => colors.info,
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: NawaSpacing.sm,
        vertical: NawaSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: fg.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(NawaRadius.full),
        border: Border.all(color: fg.withValues(alpha: 0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: fg),
            const SizedBox(width: NawaSpacing.xs),
          ],
          Text(
            label,
            style: context.nawaText.labelMedium?.copyWith(
              color: fg,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
