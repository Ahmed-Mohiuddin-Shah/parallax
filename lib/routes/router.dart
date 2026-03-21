// import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nb_utils/nb_utils.dart' show navigatorKey;
import 'package:parallax/presentation/screens/quickplay_screen_widget.dart';
import 'package:parallax/routes/app_routes.dart';

// import 'app_routes.dart';
// GoRouter configuration
final router = GoRouter(
  navigatorKey: navigatorKey,
  routes: [
    GoRoute(path: "/", builder: (context, state) => const QuickPlayScreenWidget()),
    // GoRoute(path: '/', builder: (context, state) => const SplashScreenWidget()),
    // StatefulShellRoute.indexedStack(
    //   branches: [
    //     StatefulShellBranch(
    //       routes: <RouteBase>[
    //         GoRoute(
    //           path: AppRoutes.home,
    //           pageBuilder: (context, state) =>
    //               MaterialPage(child: HomeScreenWidget()),
    //         ),
    //       ],
    //     ),
    //     StatefulShellBranch(
    //       routes: <RouteBase>[
    //         GoRoute(
    //           path: AppRoutes.allGames,
    //           pageBuilder: (context, state) =>
    //               MaterialPage(child: AllGamesScreenWidget()),
    //         ),
    //       ],
    //     ),
    //   ],
    //   builder: (context, state, navigationShell) =>
    //       ScaffoldWithNavbarStateWidget(navigationShell: navigationShell),
    // ),
    // GoRoute(
    //   path: AppRoutes.addGame,
    //   pageBuilder: (context, state) =>
    //       MaterialPage(child: AddGameScreenWidget()),
    // ),
    // GoRoute(
    //   path: AppRoutes.videoPlayer,
    //   pageBuilder: (context, state) {
    //     final extra = state.extra;
    //     final String videoUrl;
    //     final String? taskId;
    //     if (extra is Map<String, dynamic>) {
    //       videoUrl = extra['videoUrl'] as String;
    //       taskId = extra['taskId'] as String?;
    //     } else {
    //       videoUrl = extra as String;
    //       taskId = null;
    //     }
    //     return MaterialPage(
    //       child: VideoPlayerScreenWidget(videoUrl: videoUrl, taskId: taskId),
    //     );
    //   },
    // ),
    // GoRoute(
    //   path: AppRoutes.analytics,
    //   pageBuilder: (context, state) {
    //     final extra = state.extra;
    //     final String? taskId;
    //     final String? videoUrl;
    //     final String? taskName;
    //     if (extra is Map<String, dynamic>) {
    //       taskId = extra['taskId'] as String?;
    //       videoUrl = extra['videoUrl'] as String?;
    //       taskName = extra['taskName'] as String?;
    //     } else {
    //       taskId = extra as String?;
    //       videoUrl = null;
    //       taskName = null;
    //     }
    //     return MaterialPage(child: AnalyticsScreenWidget(taskId: taskId, videoUrl: videoUrl, taskName: taskName));
    //   },
    // ),
    // GoRoute(
    //   path: AppRoutes.courtAnalysis,
    //   pageBuilder: (context, state) {
    //     final extra = state.extra;
    //     final String? taskId;
    //     final String? videoUrl;
    //     final String? taskName;
    //     if (extra is Map<String, dynamic>) {
    //       taskId = extra['taskId'] as String?;
    //       videoUrl = extra['videoUrl'] as String?;
    //       taskName = extra['taskName'] as String?;
    //     } else {
    //       taskId = extra as String?;
    //       videoUrl = null;
    //       taskName = null;
    //     }
    //     return MaterialPage(child: CourtAnalysisScreenWidget(taskId: taskId, videoUrl: videoUrl, taskName: taskName));
    //   },
    // ),
    // GoRoute(
    //   path: AppRoutes.shotAnalysis,
    //   pageBuilder: (context, state) {
    //     final extra = state.extra;
    //     final String? taskId;
    //     final String? videoUrl;
    //     final String? taskName;
    //     if (extra is Map<String, dynamic>) {
    //       taskId = extra['taskId'] as String?;
    //       videoUrl = extra['videoUrl'] as String?;
    //       taskName = extra['taskName'] as String?;
    //     } else {
    //       taskId = extra as String?;
    //       videoUrl = null;
    //       taskName = null;
    //     }
    //     return MaterialPage(child: ShotAnalysisScreenWidget(taskId: taskId, videoUrl: videoUrl, taskName: taskName));
    //   },
    // ),
    // GoRoute(
    //   path: AppRoutes.courtReference,
    //   pageBuilder: (context, state) {
    //     final extra = state.extra;
    //     final String? taskId;
    //     final String? videoUrl;
    //     final String? taskName;
    //     if (extra is Map<String, dynamic>) {
    //       taskId = extra['taskId'] as String?;
    //       videoUrl = extra['videoUrl'] as String?;
    //       taskName = extra['taskName'] as String?;
    //     } else {
    //       taskId = extra as String?;
    //       videoUrl = null;
    //       taskName = null;
    //     }
    //     return MaterialPage(child: CourtReferenceScreenWidget(taskId: taskId, videoUrl: videoUrl, taskName: taskName));
    //   },
    // ),
    // GoRoute(
    //   path: AppRoutes.serveStats,
    //   pageBuilder: (context, state) {
    //     final extra = state.extra;
    //     final String? taskId;
    //     final String? videoUrl;
    //     final String? taskName;
    //     if (extra is Map<String, dynamic>) {
    //       taskId = extra['taskId'] as String?;
    //       videoUrl = extra['videoUrl'] as String?;
    //       taskName = extra['taskName'] as String?;
    //     } else {
    //       taskId = extra as String?;
    //       videoUrl = null;
    //       taskName = null;
    //     }
    //     return MaterialPage(child: ServeStatsScreenWidget(taskId: taskId, videoUrl: videoUrl, taskName: taskName));
    //   },
    // ),
  ],
);