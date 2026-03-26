import 'package:flutter/material.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';
import 'package:parallax/presentation/widgets/parallax/parallax_empty_state_box.dart';

class SocialScreen extends StatelessWidget {
  const SocialScreen({super.key, required this.tab});

  final String tab;

  @override
  Widget build(BuildContext context) {
    if (tab == 'inbox') {
      return Padding(
        padding: const EdgeInsets.fromLTRB(48, 32, 48, 24),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'SIGN IN TO READ MESSAGES, SEE FRIEND REQUESTS, ACCESS ITEMS RECEIVED FROM OTHER DEVICES, AND MORE',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                      height: 1.25,
                      fontFamily: ParallaxTokens.fontFamily,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Text(
                        'sign in',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondaryLight,
                          fontFamily: ParallaxTokens.fontFamily,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Icon(
                        Icons.open_in_new,
                        size: 12,
                        color: AppColors.textSecondaryLight.withValues(alpha: 0.8),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const ParallaxEmptyStateBox(size: 160),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(48),
      child: Text(
        '${tab.toUpperCase()} — placeholder',
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w300,
          fontFamily: ParallaxTokens.fontFamily,
          color: AppColors.textSecondaryLight,
        ),
      ),
    );
  }
}
