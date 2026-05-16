import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';
import 'package:parallax/routes/parallax_back_navigation.dart';

/// Minimal chrome for compact layout; always shows [child] (shell sub-route).
class CompactParallaxShell extends StatelessWidget {
  const CompactParallaxShell({super.key, required this.child});

  final Widget child;

  static String _titleForPath(String path) {
    if (path.startsWith('/quickplay')) return '';
    if (path.startsWith('/collection/music')) return 'music';
    if (path.startsWith('/collection')) return 'collection';
    if (path.startsWith('/marketplace')) return 'marketplace';
    if (path.startsWith('/social')) return 'social';
    if (path.startsWith('/settings')) return 'settings';
    if (path.startsWith('/signin')) return 'sign in';
    if (path.startsWith('/register')) return 'register';
    if (path.startsWith('/vectr/cars')) return 'car';
    if (path.startsWith('/vectr/expenses')) return 'expense';
    if (path.startsWith('/vectr')) return 'vectr';
    if (path.startsWith('/stub/')) {
      final parts = path.split('/').where((s) => s.isNotEmpty).toList();
      if (parts.length >= 2 && parts[0] == 'stub') return parts[1];
    }
    return 'parallax';
  }

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    final isQuickPlay = path.startsWith('/quickplay');
    final title = _titleForPath(path);

    return Scaffold(
      backgroundColor: AppColors.mobileBackground,
      appBar: isQuickPlay
          ? null
          : AppBar(
              backgroundColor: AppColors.mobileBackground,
              foregroundColor: AppColors.textPrimaryDark,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                onPressed: () => ParallaxBackNavigation.handle(context),
              ),
              title: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w300,
                  fontSize: 20,
                  letterSpacing: 0.5,
                  fontFamily: ParallaxTokens.fontFamily,
                ),
              ),
              bottom: const PreferredSize(
                preferredSize: Size.fromHeight(1),
                child: Divider(height: 1, color: AppColors.mobileDivider),
              ),
            ),
      body: child,
    );
  }
}
