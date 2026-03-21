import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:parallax/presentation/widgets/parallax/parallax_collection_sub_nav.dart';
import 'package:parallax/presentation/widgets/parallax/parallax_gradient_accent.dart';
import 'package:parallax/presentation/widgets/parallax/parallax_main_nav.dart';
import 'package:parallax/presentation/widgets/parallax/parallax_social_sub_nav.dart';
import 'package:parallax/presentation/widgets/parallax/parallax_top_utilities.dart';

class ParallaxHeader extends StatelessWidget {
  const ParallaxHeader({super.key, required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    final showCollectionSub = path.startsWith('/collection');
    final showSocialSub = path.startsWith('/social');
    final showMusicViewNav = path.startsWith('/collection/music/');

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 24, 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 4),
            child: ParallaxGradientAccent(),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: ParallaxMainNav(isDark: isDark)),
                    ParallaxTopUtilities(
                      isDark: isDark,
                      showSearch: true,
                      showMusicViewNav: showMusicViewNav,
                    ),
                  ],
                ),
                if (showCollectionSub) const ParallaxCollectionSubNav(),
                if (showSocialSub) const ParallaxSocialSubNav(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
