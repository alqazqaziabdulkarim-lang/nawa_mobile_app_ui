import 'package:flutter/material.dart';
import '../../tokens/nawa_spacing.dart';

/// Standardized spacing gap widget for use inside [Column] and [Row].
/// Replaces arbitrary [SizedBox] dimensions with strict design-system tokens.
class NawaGap extends StatelessWidget {
  final double size;

  const NawaGap._(this.size, {super.key});

  /// 4.0 px gap
  const NawaGap.xs({Key? key}) : this._(NawaSpacing.xs, key: key);

  /// 8.0 px gap
  const NawaGap.sm({Key? key}) : this._(NawaSpacing.sm, key: key);

  /// 16.0 px gap
  const NawaGap.md({Key? key}) : this._(NawaSpacing.lg, key: key);

  /// 24.0 px gap
  const NawaGap.lg({Key? key}) : this._(NawaSpacing.xl, key: key);

  /// 32.0 px gap
  const NawaGap.xl({Key? key}) : this._(NawaSpacing.xxl, key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: size, height: size);
  }
}
