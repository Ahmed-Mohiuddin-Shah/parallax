import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nb_utils/nb_utils.dart' show navigatorKey;
import 'package:parallax/presentation/screens/collection_library_screen.dart';
import 'package:parallax/presentation/screens/collection_music_screen.dart';
import 'package:parallax/presentation/screens/marketplace_screen.dart';
import 'package:parallax/presentation/screens/mini_player_screen.dart';
import 'package:parallax/presentation/screens/now_playing_screen.dart';
import 'package:parallax/presentation/screens/quickplay_screen_widget.dart';
import 'package:parallax/presentation/screens/settings_screen.dart';
import 'package:parallax/presentation/screens/social_screen.dart';
import 'package:parallax/presentation/shell/parallax_shell.dart';
import 'package:parallax/routes/app_routes.dart';

final GlobalKey<NavigatorState> _parallaxShellNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'parallaxShell',
);

final router = GoRouter(
  navigatorKey: navigatorKey,
  initialLocation: AppRoutes.quickPlay,
  routes: [
    GoRoute(
      path: '/',
      redirect: (context, state) => AppRoutes.quickPlay,
    ),
    ShellRoute(
      navigatorKey: _parallaxShellNavigatorKey,
      builder: (context, state, child) => ParallaxShell(child: child),
      routes: [
        GoRoute(
          path: '/quickplay',
          builder: (context, state) => const QuickPlayScreenWidget(),
        ),
        GoRoute(
          path: '/collection',
          redirect: (context, state) {
            if (state.uri.path == '/collection') {
              return AppRoutes.collectionDefault;
            }
            return null;
          },
          routes: [
            GoRoute(
              path: 'music',
              redirect: (context, state) {
                if (state.uri.path == '/collection/music') {
                  return AppRoutes.collectionDefault;
                }
                return null;
              },
              routes: [
                GoRoute(
                  path: ':view',
                  builder: (context, state) {
                    final view = state.pathParameters['view'] ?? 'artists';
                    return CollectionMusicScreen(view: view);
                  },
                ),
              ],
            ),
            GoRoute(
              path: ':library',
              builder: (context, state) {
                final library = state.pathParameters['library']!;
                return CollectionLibraryScreen(library: library);
              },
            ),
          ],
        ),
        GoRoute(
          path: '/marketplace',
          builder: (context, state) => const MarketplaceScreen(),
        ),
        GoRoute(
          path: '/social',
          redirect: (context, state) {
            if (state.uri.path == '/social') {
              return AppRoutes.socialDefault;
            }
            return null;
          },
          routes: [
            GoRoute(
              path: ':tab',
              builder: (context, state) {
                final tab = state.pathParameters['tab'] ?? 'inbox';
                return SocialScreen(tab: tab);
              },
            ),
          ],
        ),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsScreen(),
        ),
      ],
    ),
    GoRoute(
      path: '/now-playing',
      builder: (context, state) => const NowPlayingScreen(),
    ),
    GoRoute(
      path: '/mini-player',
      builder: (context, state) => const MiniPlayerScreen(),
    ),
  ],
);
