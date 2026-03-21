import 'package:flutter/material.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';

class ParallaxSectionHeader extends StatelessWidget {
  const ParallaxSectionHeader({
    super.key,
    required this.title,
    this.color,
    this.isDark = true,
  });

  final String title;
  final Color? color;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final defaultColor =
        isDark ? ParallaxTokens.textInactiveDark : ParallaxTokens.textSecondaryLight;
    return Text(
      title,
      style: TextStyle(
        fontSize: 42,
        fontWeight: FontWeight.w200,
        color: color ?? defaultColor,
        fontFamily: ParallaxTokens.fontFamily,
        letterSpacing: -1,
      ),
    );
  }
}
