import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';
import 'package:parallax/presentation/widgets/parallax/parallax_logo_mark.dart';
import 'package:parallax/presentation/widgets/parallax/parallax_search_field.dart';
import 'package:parallax/routes/app_routes.dart';

class ParallaxTopUtilities extends StatelessWidget {
  const ParallaxTopUtilities({
    super.key,
    required this.isDark,
    this.showSearch = true,
    this.showMusicViewNav = false,
  });

  final bool isDark;
  final bool showSearch;
  final bool showMusicViewNav;

  @override
  Widget build(BuildContext context) {
    final secondary = isDark ? ParallaxTokens.textSecondaryDark : ParallaxTokens.textSecondaryLight;
    final primary = isDark ? ParallaxTokens.textPrimaryDark : ParallaxTokens.textPrimaryLight;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () => context.go(AppRoutes.settings),
              child: Text(
                'SETTINGS',
                style: TextStyle(
                  fontSize: 10,
                  color: secondary,
                  fontFamily: ParallaxTokens.fontFamily,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text('|', style: TextStyle(fontSize: 10, color: secondary)),
            ),
            Text(
              'HELP',
              style: TextStyle(
                fontSize: 10,
                color: secondary,
                fontFamily: ParallaxTokens.fontFamily,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'SIGN IN',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: primary,
                    fontFamily: ParallaxTokens.fontFamily,
                    letterSpacing: 0.5,
                  ),
                ),
                Text(
                  'CREATE NEW ACCOUNT',
                  style: TextStyle(
                    fontSize: 10,
                    color: secondary,
                    fontFamily: ParallaxTokens.fontFamily,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 10),
            const ParallaxLogoMark(),
          ],
        ),
        if (showSearch) ...[
          const SizedBox(height: 10),
          ParallaxSearchField(isDark: isDark),
        ],
        if (showMusicViewNav) ...[
          const SizedBox(height: 10),
          const _MusicViewNavRow(),
        ],
      ],
    );
  }
}

class _MusicViewNavRow extends StatelessWidget {
  const _MusicViewNavRow();

  static const _views = ['artists', 'genres', 'albums', 'songs', 'playlists'];

  @override
  Widget build(BuildContext context) {
    final loc = GoRouterState.of(context).uri.path;
    final active = loc.split('/').length >= 4 ? loc.split('/').last : 'artists';

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: _views.map((v) {
        final isActive = active == v;
        return Padding(
          padding: const EdgeInsets.only(left: 12),
          child: GestureDetector(
            onTap: () => context.go('/collection/music/$v'),
            child: Text(
              v.toUpperCase(),
              style: TextStyle(
                fontSize: 11,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w300,
                color: isActive
                    ? ParallaxTokens.textPrimaryLight
                    : ParallaxTokens.textSecondaryLight,
                fontFamily: ParallaxTokens.fontFamily,
                letterSpacing: 0.5,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
