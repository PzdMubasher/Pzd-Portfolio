import 'package:flutter/material.dart';

/// Color tokens derived from the finalized dark navy + electric violet design system.
class AppColors {
  AppColors._();

  // Core backgrounds
  static const Color background = Color(0xFF090D1A);
  static const Color backgroundDeep = Color(0xFF060913);
  static const Color surface = Color(0xFF11162B);
  static const Color surfaceElevated = Color(0xFF171D36);
  static const Color surfaceSubtle = Color(0xFF1D2442);

  // Borders & Dividers
  static const Color border = Color(0xFF232B47);
  static const Color borderHighlight = Color(0xFF3E3572);

  // Brand accents
  static const Color primary = Color(0xFF7957FF);
  static const Color primaryLight = Color(0xFF9B7DFF);
  static const Color primaryDark = Color(0xFF5B35E5);
  static const Color secondary = Color(0xFF38BDF8);
  static const Color emerald = Color(0xFF10B981);

  // Typography
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFF9CA3AF);
  static const Color textMuted = Color(0xFF6B7280);

  // Gradients
  static const LinearGradient primaryButtonGradient = LinearGradient(
    colors: [Color(0xFF7C4DFF), Color(0xFF6332F6)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient heroHeadlineAccent = LinearGradient(
    colors: [Color(0xFF8C6EFF), Color(0xFFA78BFA)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF13182E), Color(0xFF0E1325)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
