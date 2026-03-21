import 'package:flutter/material.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';

class ParallaxLogoMark extends StatelessWidget {
  const ParallaxLogoMark({super.key, this.size = 20});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        gradient: ParallaxTokens.accentGradient,
      ),
      child: const Center(
        child: Icon(Icons.play_arrow, color: Colors.white, size: 14),
      ),
    );
  }
}
