import 'package:flutter/material.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';

/// Placeholder for menu items that do not have a full screen yet (compact flow).
class MobilePlaceholderScreen extends StatelessWidget {
  const MobilePlaceholderScreen({super.key, required this.feature});

  final String feature;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              feature,
              style: const TextStyle(
                color: AppColors.textPrimaryDark,
                fontSize: 28,
                fontWeight: FontWeight.w200,
                fontFamily: ParallaxTokens.fontFamily,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              'Coming soon.',
              style: TextStyle(
                color: AppColors.mobileTextSecondary,
                fontSize: 15,
                fontFamily: ParallaxTokens.fontFamily,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
