import 'package:flutter/material.dart';

/// Zune / Metro-inspired palette for Parallax UI.
abstract final class ParallaxTokens {
  static const Color accentPink = Color(0xFFE8117F);
  static const Color accentPinkDeep = Color(0xFFE41B58);
  static const Color accentOrange = Color(0xFFF26D21);

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accentPinkDeep, accentOrange],
  );

  static const Color quickPlayBgTop = Color(0xFF1A0A2E);
  static const Color quickPlayBgBottom = Color(0xFF0D0D0D);

  static const Color lightBackground = Color(0xFFFFFFFF);
  static const Color textPrimaryLight = Color(0xFF000000);
  static const Color textSecondaryLight = Color(0xFF808080);
  static const Color textInactiveLight = Color(0xFFB0B0B0);

  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xB3FFFFFF);
  static const Color textInactiveDark = Color(0x62FFFFFF);

  /// App-wide font family name (must match [pubspec.yaml] `family`).
  static const String fontFamily = 'Segoe UI';
  static const String fontFamilyItalic = 'Segoe UI Italic';

  static ThemeData themeLight() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: fontFamily,
      colorScheme: ColorScheme.fromSeed(
        seedColor: accentPink,
        brightness: Brightness.light,
        surface: lightBackground,
      ),
      scaffoldBackgroundColor: lightBackground,
    );
    return base.copyWith(
      textTheme: _applyFont(base.textTheme),
      primaryTextTheme: _applyFont(base.primaryTextTheme),
    );
  }

  static ThemeData themeDark() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: fontFamily,
      colorScheme: ColorScheme.fromSeed(
        seedColor: accentPink,
        brightness: Brightness.dark,
        surface: quickPlayBgBottom,
      ),
      scaffoldBackgroundColor: Colors.transparent,
    );
    return base.copyWith(
      textTheme: _applyFont(base.textTheme),
      primaryTextTheme: _applyFont(base.primaryTextTheme),
    );
  }

  static TextTheme _applyFont(TextTheme t) {
    return t.copyWith(
      displayLarge: t.displayLarge?.copyWith(fontFamily: fontFamily),
      displayMedium: t.displayMedium?.copyWith(fontFamily: fontFamily),
      displaySmall: t.displaySmall?.copyWith(fontFamily: fontFamily),
      headlineLarge: t.headlineLarge?.copyWith(fontFamily: fontFamily),
      headlineMedium: t.headlineMedium?.copyWith(fontFamily: fontFamily),
      headlineSmall: t.headlineSmall?.copyWith(fontFamily: fontFamily),
      titleLarge: t.titleLarge?.copyWith(fontFamily: fontFamily),
      titleMedium: t.titleMedium?.copyWith(fontFamily: fontFamily),
      titleSmall: t.titleSmall?.copyWith(fontFamily: fontFamily),
      bodyLarge: t.bodyLarge?.copyWith(fontFamily: fontFamily),
      bodyMedium: t.bodyMedium?.copyWith(fontFamily: fontFamily),
      bodySmall: t.bodySmall?.copyWith(fontFamily: fontFamily),
      labelLarge: t.labelLarge?.copyWith(fontFamily: fontFamily),
      labelMedium: t.labelMedium?.copyWith(fontFamily: fontFamily),
      labelSmall: t.labelSmall?.copyWith(fontFamily: fontFamily),
    );
  }
}
