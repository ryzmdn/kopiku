import 'package:flutter/material.dart';

class AppColors {
  static const Map<String, Color> palette = {
    'primary': Color(0xFFDC8E22),
    'backgroundLight': Color(0xFFFCBCA4),
    'accentDark': Color(0xFFA55C3C),
    'neutral': Color(0xFFA77661),
    'secondary': Color(0xFFAEBCD4),
    'textDark': Color(0xFF614234),
    'white': Colors.white,
  };

  static Color get primary => palette['primary']!;
  static Color get backgroundLight => palette['backgroundLight']!;
  static Color get accentDark => palette['accentDark']!;
  static Color get neutral => palette['neutral']!;
  static Color get secondary => palette['secondary']!;
  static Color get textDark => palette['textDark']!;
  static Color get white => palette['white']!;
}

class AppTextStyles {
  static TextStyle get title => TextStyle(
        color: AppColors.textDark,
        fontWeight: FontWeight.bold,
        fontSize: 20,
      );

  static TextStyle get subtitle => TextStyle(
        color: AppColors.textDark,
        fontWeight: FontWeight.w600,
        fontSize: 16,
      );

  static TextStyle get body => TextStyle(
        color: AppColors.textDark,
        fontSize: 14,
      );
}
