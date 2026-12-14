import 'package:flutter/services.dart';

/// Unified haptic feedback helpers for Nawa UI components.
class NawaHaptics {
  const NawaHaptics._();

  static Future<void> light() => HapticFeedback.lightImpact();
  static Future<void> medium() => HapticFeedback.mediumImpact();
  static Future<void> selection() => HapticFeedback.selectionClick();
}
