import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';

/// MUSIC · VIDEOS · PICTURES · … under main nav (Collection area).
class ParallaxCollectionSubNav extends StatelessWidget {
  const ParallaxCollectionSubNav({super.key});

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

    return Padding(
      padding: const EdgeInsets.only(left: 44, top: 8),
      child: Row(
        children: _libraries.map((lib) {
          final isActive = lib == active;
          return Padding(
            padding: const EdgeInsets.only(right: 14),
            child: GestureDetector(
              onTap: () {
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

  String _libraryFromPath(String path) {
    if (path.startsWith('/collection/music')) return 'music';
    for (final lib in _libraries) {
      if (lib != 'music' && path.startsWith('/collection/$lib')) return lib;
    }
    return 'music';
  }
}
