import 'package:flutter/material.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';
import 'package:parallax/configs/globals.dart';
import 'package:parallax/configs/utils/utils.dart';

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
    final defaultColor = isDark
        ? AppColors.textInactiveDark
        : AppColors.textSecondaryLight;
    final textStyle = TextStyle(
      fontSize: AppGlobals.dts.fs50,
      fontWeight: FontWeight.w200,
      color: color ?? defaultColor,
      fontFamily: ParallaxTokens.fontFamily,
      letterSpacing: -1,
    );
    return Transform.translate(
      offset: Offset(
        0,
        XUtils.getFontMetric(
          context: context,
          textWidget: Text(title, style: textStyle),
          metricType: FontMetricType.descender,
        ),
      ),
      child: Text(title, style: textStyle),
    );
  }
}
