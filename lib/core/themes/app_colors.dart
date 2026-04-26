

import 'package:flutter/material.dart';

class AppColors {
  // Brand
  static const Color primary = Color(0xFF1A1A2E);
  static const Color accent = Color(0xFF2563EB);

  // Backgrounds
  static const Color scaffold = Color(0xFFE8ECF0);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color sidebarBg = Color(0xFFFFFFFF);
  static const Color rowHover = Color(0xFFF8FAFC);
  static const Color activeNav = Color(0xFFF0F4FF);

  // Text
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textMuted = Color(0xFF94A3B8);
  static const Color textActive = Color(0xFF2563EB);

  // Border
  static const Color border = Color(0xFFE2E8F0);
  static const Color divider = Color(0xFFF1F5F9);

  // Sidebar
  static const double sidebarWidth = 210.0;
  static const double topBarHeight = 64.0;
}

class AppTextStyles {
  static const TextStyle pageTitle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    letterSpacing: -0.3,
  );

  static const TextStyle sectionLabel = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: AppColors.textMuted,
    letterSpacing: 0.8,
  );

  static const TextStyle navItem = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );

  static const TextStyle tableHeader = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
  );

  static const TextStyle tableCell = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  static const TextStyle tableCellMuted = TextStyle(
    fontSize: 12,
    color: AppColors.textSecondary,
  );
}