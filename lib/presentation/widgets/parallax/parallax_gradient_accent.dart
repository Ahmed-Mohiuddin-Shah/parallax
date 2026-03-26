import 'package:flutter/material.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';

/// Thin vertical strip (Zune-style) at the left of the header row.
class ParallaxGradientAccent extends StatelessWidget {
  const ParallaxGradientAccent({super.key, this.width = 4, this.height = 40});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: const BoxDecoration(gradient: AppColors.accentGradient),
    );
  }
}
