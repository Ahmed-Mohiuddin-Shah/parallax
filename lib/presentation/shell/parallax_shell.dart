import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';
import 'package:parallax/presentation/widgets/parallax/parallax_header.dart';
import 'package:parallax/presentation/widgets/parallax/parallax_now_playing_bar.dart';

class ParallaxShell extends StatelessWidget {
  const ParallaxShell({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    final isDark = path.startsWith('/quickplay');

    return Scaffold(
      body: DecoratedBox(
        decoration: isDark
            ? const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    ParallaxTokens.quickPlayBgTop,
                    ParallaxTokens.quickPlayBgBottom,
                  ],
                ),
              )
            : const BoxDecoration(color: ParallaxTokens.lightBackground),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ParallaxHeader(isDark: isDark),
            Expanded(child: child),
            ParallaxNowPlayingBar(isDark: isDark),
          ],
        ),
      ),
    );
  }
}
