import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFFDC8E22);
  static const Color backgroundLight = Color(0xFFFCBCA4);
  static const Color accentDark = Color(0xFFA55C3C);
  static const Color neutral = Color(0xFFA77661);
  static const Color secondary = Color(0xFFAEBCD4);
  static const Color textDark = Color(0xFF614234);
  static const Color white = Colors.white;
}

class AppTextStyles {
  static TextStyle get title => const TextStyle(
        color: AppColors.textDark,
        fontWeight: FontWeight.bold,
        fontSize: 20,
      );

  static TextStyle get subtitle => const TextStyle(
        color: AppColors.textDark,
        fontWeight: FontWeight.w600,
        fontSize: 16,
      );

  static TextStyle get body => const TextStyle(
        color: AppColors.textDark,
        fontSize: 14,
      );
}
