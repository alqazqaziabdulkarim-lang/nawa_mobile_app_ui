import 'package:flutter/material.dart';

/// Shadow / elevation tokens for Nawa UI.
class NawaShadows {
  const NawaShadows._();

  static List<BoxShadow> sm(Brightness brightness) {
    final alpha = brightness == Brightness.light ? 0.05 : 0.20;
    return [
      BoxShadow(
        color: Colors.black.withValues(alpha: alpha),
        blurRadius: 6,
        offset: const Offset(0, 2),
      ),
    ];
  }

  static List<BoxShadow> md(Brightness brightness) {
    final alpha = brightness == Brightness.light ? 0.08 : 0.28;
    return [
      BoxShadow(
        color: Colors.black.withValues(alpha: alpha),
        blurRadius: 14,
        offset: const Offset(0, 4),
      ),
    ];
  }

  static List<BoxShadow> lg(Brightness brightness) {
    final alpha = brightness == Brightness.light ? 0.12 : 0.36;
    return [
      BoxShadow(
        color: Colors.black.withValues(alpha: alpha),
        blurRadius: 24,
        offset: const Offset(0, 8),
      ),
    ];
  }
}
