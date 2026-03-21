import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';
import 'package:parallax/routes/app_routes.dart';

class ParallaxMainNav extends StatelessWidget {
  const ParallaxMainNav({super.key, required this.isDark});

  final bool isDark;

  static const _items = [
    ('quickplay', AppRoutes.quickPlay),
    ('collection', AppRoutes.collectionDefault),
    ('marketplace', AppRoutes.marketplace),
    ('social', AppRoutes.socialDefault),
  ];

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    final active = _activeKey(path);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
        IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRoutes.quickPlay);
            }
          },
          icon: Icon(
            Icons.arrow_back_ios_new,
            size: 14,
            color: isDark ? ParallaxTokens.textSecondaryDark : ParallaxTokens.textSecondaryLight,
          ),
        ),
        const SizedBox(width: 12),
        ..._items.map((e) {
          final isActive = active.isNotEmpty && e.$1 == active;
          return Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () => context.go(e.$2),
              child: Text(
                e.$1,
                style: TextStyle(
                  fontSize: isActive ? 24 : 20,
                  fontWeight: isActive ? FontWeight.w400 : FontWeight.w200,
                  color: isActive
                      ? (isDark ? ParallaxTokens.textPrimaryDark : ParallaxTokens.textPrimaryLight)
                      : (isDark ? ParallaxTokens.textInactiveDark : ParallaxTokens.textInactiveLight),
                  fontFamily: ParallaxTokens.fontFamily,
                ),
              ),
            ),
          );
        }),
      ],
      ),
    );
  }

  String _activeKey(String path) {
    if (path.startsWith('/quickplay')) return 'quickplay';
    if (path.startsWith('/collection')) return 'collection';
    if (path.startsWith('/marketplace')) return 'marketplace';
    if (path.startsWith('/social')) return 'social';
    if (path.startsWith('/settings')) return '';
    return 'quickplay';
  }
}
