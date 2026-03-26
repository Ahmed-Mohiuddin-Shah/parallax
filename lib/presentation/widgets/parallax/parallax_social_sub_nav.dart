import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';

class ParallaxSocialSubNav extends StatelessWidget {
  const ParallaxSocialSubNav({super.key});

  static const _tabs = ['friends', 'me', 'inbox'];

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    final seg = path.split('/').where((s) => s.isNotEmpty).toList();
    final active = seg.length >= 2 ? seg[1] : 'inbox';

    return Padding(
      padding: const EdgeInsets.only(left: 44, top: 8),
      child: Row(
        children: _tabs.map((tab) {
          final isActive = tab == active;
          return Padding(
            padding: const EdgeInsets.only(right: 14),
            child: GestureDetector(
              onTap: () => context.go('/social/$tab'),
              child: Text(
                tab.toUpperCase(),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w300,
                  color: isActive
                      ? AppColors.textPrimaryLight
                      : AppColors.textSecondaryLight,
                  fontFamily: ParallaxTokens.fontFamily,
                  letterSpacing: 0.6,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
