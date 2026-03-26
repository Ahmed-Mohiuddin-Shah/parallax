import 'package:flutter/material.dart';

class AppColors {
  static const Color quickPlayBackground = Color(0xFF11090F);
  static const Color quickPlayFadedCenter = Color(0xFF3B373A);

  static const Color accentPink = Color(0xFFF10EA0);
  static const Color accentOrange = Color(0xFFE95214);

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.accentPink, AppColors.accentOrange],
  );

    static const Color lightBackground = Color(0xFFFFFFFF);
  static const Color textPrimaryLight = Color(0xFF000000);
  static const Color textSecondaryLight = Color(0xFF808080);
  static const Color textInactiveLight = Color(0xFFB0B0B0);

  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xB3FFFFFF);
  static const Color textInactiveDark = Color(0x62FFFFFF);

  static const Color transparent = Colors.transparent;

  AppColors._();
}
