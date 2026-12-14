import 'package:flutter/material.dart';
import '../../theme/nawa_theme_extension.dart';
import '../../tokens/nawa_spacing.dart';

/// A centered loading indicator with an optional message.
class NawaLoading extends StatelessWidget {
  final String? message;

  const NawaLoading({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    final colors = context.nawaColors;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(colors.primary),
          ),
          if (message != null) ...[
            const SizedBox(height: NawaSpacing.md),
            Text(
              message!,
              style: context.nawaText.bodyMedium?.copyWith(
                color: colors.textSecondary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
