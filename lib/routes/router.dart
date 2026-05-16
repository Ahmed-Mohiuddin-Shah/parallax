import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nb_utils/nb_utils.dart' show navigatorKey;
import 'package:parallax/configs/utils/utils.dart';
import 'package:parallax/features/vectr/application/vectr_cubits.dart'
    show CarDetailCubit, ExpenseDetailCubit, VectrDashboardCubit;
import 'package:parallax/features/vectr/data/vectr_repositories.dart';
import 'package:parallax/features/vectr/presentation/vectr_screens.dart';
import 'package:parallax/presentation/screens/collection_library_screen.dart';
import 'package:parallax/presentation/screens/collection_music_screen.dart';
import 'package:parallax/presentation/screens/marketplace_screen.dart';
import 'package:parallax/presentation/screens/mini_player_screen.dart';
import 'package:parallax/presentation/screens/mobile_placeholder_screen.dart';
import 'package:parallax/presentation/screens/now_playing_screen.dart';
import 'package:parallax/presentation/screens/quickplay_screen_widget.dart';
import 'package:parallax/presentation/screens/settings_screen.dart';
import 'package:parallax/presentation/screens/social_screen.dart';
import 'package:parallax/presentation/shell/parallax_shell.dart';
import 'package:parallax/routes/app_routes.dart';

final GlobalKey<NavigatorState> _parallaxShellNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'parallaxShell');

CustomTransitionPage<void> _slidePage({
  required GoRouterState state,
  required Widget child,
}) {
  const curve = Curves.easeInOutCubic;
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 500),
    reverseTransitionDuration: const Duration(milliseconds: 500),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      // Incoming route: [animation] 0→1 slides/fades in from the left.
      // Outgoing route (covered by a push): [secondaryAnimation] 0→1 slides/fades out to the right.
      final enterSlide = Tween<Offset>(
        begin: const Offset(-1.0, 0.0),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: animation, curve: curve));

      final exitSlide = Tween<Offset>(
        begin: Offset.zero,
        end: const Offset(1.0, 0.0),
      ).animate(CurvedAnimation(parent: secondaryAnimation, curve: curve));

      final enterFade = CurvedAnimation(parent: animation, curve: curve);
      final exitFade = Tween<double>(
        begin: 1.0,
        end: 0.0,
      ).animate(CurvedAnimation(parent: secondaryAnimation, curve: curve));

      return SlideTransition(
        position: exitSlide,
        child: SlideTransition(
          position: enterSlide,
          child: FadeTransition(
            opacity: exitFade,
            child: FadeTransition(opacity: enterFade, child: child),
          ),
        ),
      );
    },
  );
}

CustomTransitionPage<void> _compactPage({
  required GoRouterState state,
  required Widget child,
}) {
  const curve = Curves.easeOutCubic;
  const duration = Duration(milliseconds: 380);
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: duration,
    reverseTransitionDuration: duration,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final enterSlide = Tween<Offset>(
        begin: const Offset(0.0, 0.1),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: animation, curve: curve));

      final exitSlide = Tween<Offset>(
        begin: Offset.zero,
        end: const Offset(0.0, -0.06),
      ).animate(CurvedAnimation(parent: secondaryAnimation, curve: curve));

      final enterScale = Tween<double>(
        begin: 0.94,
        end: 1.0,
      ).animate(CurvedAnimation(parent: animation, curve: curve));

      final enterFade = CurvedAnimation(parent: animation, curve: curve);
      final exitFade = Tween<double>(
        begin: 1.0,
        end: 0.0,
      ).animate(CurvedAnimation(parent: secondaryAnimation, curve: curve));

      return SlideTransition(
        position: exitSlide,
        child: FadeTransition(
          opacity: exitFade,
          child: SlideTransition(
            position: enterSlide,
            child: FadeTransition(
              opacity: enterFade,
              child: ScaleTransition(scale: enterScale, child: child),
            ),
          ),
        ),
      );
    },
  );
}

CustomTransitionPage<void> _shellPage(
  BuildContext context,
  GoRouterState state,
  Widget child,
) {
  return XUtils.isCompactLayout(context)
      ? _compactPage(state: state, child: child)
      : _slidePage(state: state, child: child);
}

final router = GoRouter(
  navigatorKey: navigatorKey,
  initialLocation: AppRoutes.quickPlay,
  routes: [
    GoRoute(path: '/', redirect: (context, state) => AppRoutes.quickPlay),
    ShellRoute(
      navigatorKey: _parallaxShellNavigatorKey,
      builder: (context, state, child) => ParallaxShell(child: child),
      routes: [
        GoRoute(
          path: '/signin',
          pageBuilder: (context, state) =>
              _shellPage(context, state, const SignInScreen()),
        ),
        GoRoute(
          path: '/register',
          pageBuilder: (context, state) =>
              _shellPage(context, state, const RegisterScreen()),
        ),
        GoRoute(
          path: '/quickplay',
          pageBuilder: (context, state) =>
              _shellPage(context, state, const QuickPlayScreenWidget()),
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
                  pageBuilder: (context, state) {
                    final view = state.pathParameters['view'] ?? 'artists';
                    return _shellPage(
                      context,
                      state,
                      CollectionMusicScreen(view: view),
                    );
                  },
                ),
              ],
            ),
            GoRoute(
              path: ':library',
              pageBuilder: (context, state) {
                final library = state.pathParameters['library']!;
                return _shellPage(
                  context,
                  state,
                  CollectionLibraryScreen(library: library),
                );
              },
            ),
          ],
        ),
        GoRoute(
          path: '/marketplace',
          pageBuilder: (context, state) =>
              _shellPage(context, state, const MarketplaceScreen()),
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
              pageBuilder: (context, state) {
                final tab = state.pathParameters['tab'] ?? 'inbox';
                return _shellPage(context, state, SocialScreen(tab: tab));
              },
            ),
          ],
        ),
        GoRoute(
          path: '/settings',
          pageBuilder: (context, state) =>
              _shellPage(context, state, const SettingsScreen()),
        ),
        GoRoute(
          path: '/vectr',
          pageBuilder: (context, state) => _shellPage(
            context,
            state,
            BlocProvider(
              create: (context) => VectrDashboardCubit(
                carsRepository: context.read<CarsRepository>(),
                expensesRepository: context.read<ExpensesRepository>(),
                analyticsRepository: context.read<AnalyticsRepository>(),
              ),
              child: const VectrDashboardScreen(),
            ),
          ),
          routes: [
            GoRoute(
              path: 'cars/:carId',
              pageBuilder: (context, state) {
                final carId = state.pathParameters['carId']!;
                return _shellPage(
                  context,
                  state,
                  BlocProvider(
                    create: (context) => CarDetailCubit(
                      carsRepository: context.read<CarsRepository>(),
                      expensesRepository: context.read<ExpensesRepository>(),
                    ),
                    child: VectrCarDetailScreen(carId: carId),
                  ),
                );
              },
            ),
            GoRoute(
              path: 'expenses/:expenseId',
              pageBuilder: (context, state) {
                final expenseId = state.pathParameters['expenseId']!;
                return _shellPage(
                  context,
                  state,
                  BlocProvider(
                    create: (context) =>
                        ExpenseDetailCubit(context.read<ExpensesRepository>()),
                    child: VectrExpenseDetailScreen(expenseId: expenseId),
                  ),
                );
              },
            ),
          ],
        ),
        GoRoute(
          path: '/stub/:id',
          pageBuilder: (context, state) {
            final id = state.pathParameters['id'] ?? '';
            return _shellPage(
              context,
              state,
              MobilePlaceholderScreen(feature: id),
            );
          },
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
