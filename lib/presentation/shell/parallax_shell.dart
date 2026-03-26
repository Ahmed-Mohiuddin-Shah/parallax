import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/utils/utils.dart';
import 'package:parallax/presentation/screens/mini_player_screen.dart';
import 'package:parallax/presentation/widgets/parallax/parallax_header.dart';
import 'package:parallax/presentation/widgets/parallax/parallax_now_playing_bar.dart';

class ParallaxShell extends StatelessWidget {
  const ParallaxShell({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    final Size size = XUtils.getDimensions(context);
    final isDark = path.startsWith('/quickplay');

    final bool isMobile = size.width < 600;
    final bool isPortrait = size.height > size.width;

    if (isMobile || isPortrait) {
      return MiniPlayerScreen();
    }

    return Scaffold(
      body: DecoratedBox(
        decoration: isDark
            ? const BoxDecoration(color: AppColors.quickPlayBackground)
            : const BoxDecoration(color: AppColors.lightBackground),
        child: DecoratedBox(
          decoration: isDark
              ? BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      AppColors.quickPlayFadedCenter,
                      AppColors.quickPlayBackground,
                      AppColors.quickPlayBackground.withValues(alpha: 0.8),
                    ],
                    center: Alignment.center,
                    radius: 1,
                    stops: const [0.0, 0.3, 1.0],
                  ),
                )
              : const BoxDecoration(),
          child: Column(
            children: [
              ParallaxHeader(isDark: isDark),
              Expanded(child: child),
              ParallaxNowPlayingBar(isDark: isDark),
            ],
          ),
        ),
      ),
    );
  }
}
