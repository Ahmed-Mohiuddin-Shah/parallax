import 'package:flutter/material.dart';

/// Zune / Metro-inspired palette for Parallax UI.
abstract final class ParallaxTokens {
  static const Color accentPink = Color(0xFFE8117F);
  static const Color accentPinkDeep = Color(0xFFE41B58);
  static const Color accentOrange = Color(0xFFF26D21);

  /// App-wide font family name (must match [pubspec.yaml] `family`).
  static const String fontFamily = 'Segoe UI';
  static const String fontFamilyItalic = 'Segoe UI Italic';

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
