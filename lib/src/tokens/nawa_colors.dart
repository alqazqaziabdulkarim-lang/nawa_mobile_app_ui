import 'package:flutter/material.dart';

/// Raw primitive color constants for Nawa UI.
class NawaColors {
  const NawaColors._();

  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Color(0x00000000);

  // Neutral Light
  static const Color neutral50 = Color(0xFFF6F7F9);
  static const Color neutral100 = Color(0xFFF0F2F5);
  static const Color neutral200 = Color(0xFFDADDE1);
  static const Color neutral500 = Color(0xFF65676B);
  static const Color neutral900 = Color(0xFF1C1E21);

  // Neutral Dark
  static const Color dark50 = Color(0xFFF3F4F6);
  static const Color dark400 = Color(0xFF9CA3AF);
  static const Color dark700 = Color(0xFF2D333E);
  static const Color dark800 = Color(0xFF222730);
  static const Color dark900 = Color(0xFF181C22);
  static const Color dark950 = Color(0xFF0F1216);

  // Semantic Defaults
  static const Color successLight = Color(0xFF16A34A);
  static const Color successDark = Color(0xFF22C55E);
  static const Color warningLight = Color(0xFFD97706);
  static const Color warningDark = Color(0xFFF59E0B);
  static const Color errorLight = Color(0xFFDC2626);
  static const Color errorDark = Color(0xFFEF4444);
  static const Color infoLight = Color(0xFF2563EB);
  static const Color infoDark = Color(0xFF3B82F6);
}
