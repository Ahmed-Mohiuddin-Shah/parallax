import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const SizedBox(height: 4),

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
                    ? AppColors.textPrimaryLight
                    : AppColors.textSecondaryLight,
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
