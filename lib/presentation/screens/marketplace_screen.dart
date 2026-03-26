import 'package:flutter/material.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';

class MarketplaceScreen extends StatelessWidget {
  const MarketplaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(48, 40, 48, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'MARKETPLACE',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w200,
              fontFamily: ParallaxTokens.fontFamily,
              letterSpacing: 1,
            ),
          ),
          SizedBox(height: 16),
          Text(
            'Browse music and videos on Parallax Marketplace (placeholder).',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondaryLight,
              fontFamily: ParallaxTokens.fontFamily,
            ),
          ),
        ],
      ),
    );
  }
}
