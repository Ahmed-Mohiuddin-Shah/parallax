import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';

/// MUSIC · VIDEOS · PICTURES · … under main nav (Collection area).
class ParallaxCollectionSubNav extends StatelessWidget {
  const ParallaxCollectionSubNav({
    super.key,
    required this.showMusicViewNav,
    required this.showCollectionSub,
  });

  final bool showMusicViewNav;
  final bool showCollectionSub;

  static const _libraries = [
    'music',
    'videos',
    'pictures',
    'podcasts',
    'channels',
  ];

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    final active = _libraryFromPath(path);

    return AnimatedOpacity(
      opacity: showCollectionSub ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: _libraries.map((lib) {
                final isActive = lib == active;
                return Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: GestureDetector(
                    onTap: () {
                      if (!showCollectionSub) return;
                      if (lib == 'music') {
                        context.go('/collection/music/artists');
                      } else {
                        context.go('/collection/$lib');
                      }
                    },
                    child: Text(
                      lib.toUpperCase(),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: isActive
                            ? FontWeight.w600
                            : FontWeight.w300,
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
          ),
          Expanded(
            child: (showMusicViewNav)
                ? _MusicViewNavRow(showMusicViewNav: showMusicViewNav)
                : SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  String _libraryFromPath(String path) {
    if (path.startsWith('/collection/music')) return 'music';
    for (final lib in _libraries) {
      if (lib != 'music' && path.startsWith('/collection/$lib')) return lib;
    }
    return 'music';
  }
}

class _MusicViewNavRow extends StatelessWidget {
  const _MusicViewNavRow({required this.showMusicViewNav});

  final bool showMusicViewNav;

  static const _views = ['artists', 'genres', 'albums', 'songs', 'playlists'];

  @override
  Widget build(BuildContext context) {
    final loc = GoRouterState.of(context).uri.path;
    final active = loc.split('/').length >= 4 ? loc.split('/').last : 'artists';

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.end,
      children: _views.map((v) {
        final isActive = active == v;
        return Padding(
          padding: const EdgeInsets.only(right: 12),
          child: GestureDetector(
            onTap: () {
              if (!showMusicViewNav) return;
              context.go('/collection/music/$v');
            },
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
