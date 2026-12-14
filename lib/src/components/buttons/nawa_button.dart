import 'package:flutter/material.dart';
import '../../theme/nawa_theme_extension.dart';
import '../../tokens/nawa_spacing.dart';

enum NawaButtonVariant { primary, secondary, outline, ghost, danger }

enum NawaSize {
  sm(36.0),
  md(48.0),
  lg(56.0);

  final double height;
  const NawaSize(this.height);
}

/// A versatile, theme-aware button for Nawa apps with strict size & variant presets.
class NawaButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final NawaButtonVariant variant;
  final NawaSize size;
  final IconData? icon;
  final bool isLoading;
  final bool isExpanded;
  final double? height;

  const NawaButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = NawaButtonVariant.primary,
    this.size = NawaSize.md,
    this.icon,
    this.isLoading = false,
    this.isExpanded = false,
    this.height,
  });

  const NawaButton.primary({
    super.key,
    required this.label,
    this.onPressed,
    this.size = NawaSize.md,
    this.icon,
    this.isLoading = false,
    this.isExpanded = false,
    this.height,
  }) : variant = NawaButtonVariant.primary;

  const NawaButton.secondary({
    super.key,
    required this.label,
    this.onPressed,
    this.size = NawaSize.md,
    this.icon,
    this.isLoading = false,
    this.isExpanded = false,
    this.height,
  }) : variant = NawaButtonVariant.secondary;

  const NawaButton.outline({
    super.key,
    required this.label,
    this.onPressed,
    this.size = NawaSize.md,
    this.icon,
    this.isLoading = false,
    this.isExpanded = false,
    this.height,
  }) : variant = NawaButtonVariant.outline;

  const NawaButton.ghost({
    super.key,
    required this.label,
    this.onPressed,
    this.size = NawaSize.md,
    this.icon,
    this.isLoading = false,
    this.isExpanded = false,
    this.height,
  }) : variant = NawaButtonVariant.ghost;

  const NawaButton.danger({
    super.key,
    required this.label,
    this.onPressed,
    this.size = NawaSize.md,
    this.icon,
    this.isLoading = false,
    this.isExpanded = false,
    this.height,
  }) : variant = NawaButtonVariant.danger;

  @override
  Widget build(BuildContext context) {
    final colors = context.nawaColors;
    final radius = BorderRadius.circular(context.nawa.borderRadius);
    final effectiveOnPressed = isLoading ? null : onPressed;
    final effectiveHeight = height ?? size.height;

    Color bgColor;
    Color fgColor;
    BorderSide? side;

    switch (variant) {
      case NawaButtonVariant.primary:
        bgColor = colors.primary;
        fgColor = colors.onPrimary;
      case NawaButtonVariant.secondary:
        bgColor = colors.secondary;
        fgColor = colors.onSecondary;
      case NawaButtonVariant.outline:
        bgColor = Colors.transparent;
        fgColor = colors.primary;
        side = BorderSide(color: colors.border);
      case NawaButtonVariant.ghost:
        bgColor = Colors.transparent;
        fgColor = colors.primary;
      case NawaButtonVariant.danger:
        bgColor = colors.error;
        fgColor = Colors.white;
    }

    final child = isLoading
        ? SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(fgColor),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18, color: fgColor),
                const SizedBox(width: NawaSpacing.sm),
              ],
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: context.nawaText.labelLarge?.copyWith(color: fgColor),
                ),
              ),
            ],
          );

    return LayoutBuilder(
      builder: (context, constraints) {
        final shouldExpand = isExpanded && constraints.hasBoundedWidth;
        return SizedBox(
          height: effectiveHeight,
          width: shouldExpand ? double.infinity : null,
          child: Material(
            color: effectiveOnPressed == null
                ? bgColor.withValues(alpha: 0.5)
                : bgColor,
            shape: RoundedRectangleBorder(
              borderRadius: radius,
              side: side ?? BorderSide.none,
            ),
            child: InkWell(
              onTap: effectiveOnPressed,
              borderRadius: radius,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: NawaSpacing.xl),
                child: Center(child: child),
              ),
            ),
          ),
        );
      },
    );
  }
}
