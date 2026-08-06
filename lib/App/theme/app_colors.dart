import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary
  static const Color primary = Color(0xFF6C4DFF);
  static const Color primaryDark = Color(0xFF5A3EF2);
  static const Color primaryLight = Color(0xFF8B73FF);

  // Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      Color(0xFF6C4DFF),
      Color(0xFF7C5CFF),
    ],
  );

  // Background
  static const Color background = Color(0xFFF8F9FD);
  static const Color card = Colors.white;
  static const Color scaffold = Colors.white;

  // Text
  static const Color textPrimary = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color hint = Color(0xFF9CA3AF);

  // Border
  static const Color border = Color(0xFFE5E7EB);
  static const Color divider = Color(0xFFF0F2F5);

  // Status
  static const Color success = Color(0xFF22C55E);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);

  // Icons
  static const Color icon = Color(0xFF6B7280);

  // Questionnaire Card Colors
  static const Color surveyPurple = Color(0xFFF1EDFF);
  static const Color surveyBlue = Color(0xFFEAF2FF);
  static const Color surveyGreen = Color(0xFFE8F8EC);

  // Shadow
  static const Color shadow = Color(0x14000000);
}