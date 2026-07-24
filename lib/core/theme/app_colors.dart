import 'package:flutter/material.dart';

/// Centralized color palette derived from the Nova Bank design set.
/// All UI code must reference these constants instead of hardcoding colors.
abstract class AppColors {
  AppColors._();

  // Brand
  static const Color primary = Color(0xFF152A61);
  static const Color primaryDark = Color(0xFF0F1E4D);
  static const Color primaryLight = Color(0xFF2C4488);

  // Surfaces
  static const Color background = Color(0xFFF5F7FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE7E9F0);
  static const Color divider = Color(0xFFEFF1F5);

  // Text
  static const Color textPrimary = Color(0xFF14161F);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textMuted = Color(0xFF9CA3AF);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Status: success
  static const Color success = Color(0xFF16A34A);
  static const Color successBackground = Color(0xFFDFF7E6);

  // Status: warning
  static const Color warning = Color(0xFFB4740B);
  static const Color warningBackground = Color(0xFFFCEED2);
  static const Color warningBorder = Color(0xFFF5A524);

  // Status: error / destructive
  static const Color error = Color(0xFFDC2626);
  static const Color errorBackground = Color(0xFFFCE8E8);

  // Info banner (used across confirmation/notice cards)
  static const Color infoBackground = Color(0xFFE7EDFB);
  static const Color infoText = Color(0xFF1F3B8C);

  // Disabled state
  static const Color disabledBackground = Color(0xFFB9C0D6);
  static const Color disabledText = Color(0xFFFFFFFF);

  // Icon avatar circles (e.g. loan type icons)
  static const Color avatarBackground = Color(0xFFE4E9F7);
}
