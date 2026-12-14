import 'package:flutter/material.dart';
import '../../theme/nawa_theme_extension.dart';
import '../../tokens/nawa_radius.dart';

/// A compact, theme-aware icon button for Nawa apps.
class NawaIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final Color? color;
  final Color? backgroundColor;
  final String? tooltip;
  final double size;

  const NawaIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.color,
    this.backgroundColor,
    this.tooltip,
    this.size = 40.0,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.nawaColors;

    final button = SizedBox(
      width: size,
      height: size,
      child: Material(
        color: backgroundColor ?? colors.surfaceVariant,
        borderRadius: BorderRadius.circular(NawaRadius.md),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(NawaRadius.md),
          child: Icon(
            icon,
            size: size * 0.5,
            color: color ?? colors.textPrimary,
          ),
        ),
      ),
    );

    if (tooltip != null) {
      return Tooltip(message: tooltip!, child: button);
    }
    return button;
  }
}
