import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:parallax/routes/app_routes.dart';

/// Back behavior: pop [GoRouter] history when possible; otherwise toggle
/// between Quickplay and Collection (never exits the app from shell routes).
abstract final class ParallaxBackNavigation {
  static void handle(BuildContext context) {
    final router = GoRouter.of(context);
    if (router.canPop()) {
      router.pop();
      return;
    }
    _toggleQuickPlayAndCollection(context);
  }

  static void _toggleQuickPlayAndCollection(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    if (path.startsWith(AppRoutes.quickPlay)) {
      context.go(AppRoutes.collectionDefault);
    } else if (path.startsWith('/collection')) {
      context.go(AppRoutes.quickPlay);
    } else {
      context.go(AppRoutes.quickPlay);
    }
  }
}
