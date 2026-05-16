import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';
import 'package:parallax/configs/globals.dart';
import 'package:parallax/configs/utils/utils.dart';
import 'package:parallax/routes/app_routes.dart';
import 'package:parallax/routes/parallax_back_navigation.dart';

class ParallaxMainNav extends StatelessWidget {
  const ParallaxMainNav({super.key, required this.isDark});

  final bool isDark;

  static const _items = [
    ('quickplay', AppRoutes.quickPlay),
    ('collection', AppRoutes.collectionDefault),
    ('marketplace', AppRoutes.marketplace),
    ('social', AppRoutes.socialDefault),
    ('vectr', AppRoutes.vectr),
  ];

  @override
  Widget build(BuildContext context) {
    final Size size = XUtils.getDimensions(context);
    final path = GoRouterState.of(context).uri.path;
    final active = _activeKey(path);

    final textStyleInactive = TextStyle(
      fontSize: AppGlobals.dts.fs24,
      fontWeight: FontWeight.w200,
      color: isDark ? AppColors.textInactiveDark : AppColors.textInactiveLight,
      fontFamily: ParallaxTokens.fontFamily,
    );

    final textStyleActive = TextStyle(
      fontSize: AppGlobals.dts.fs24,
      fontWeight: FontWeight.w400,
      color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
      fontFamily: ParallaxTokens.fontFamily,
    );

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () => ParallaxBackNavigation.handle(context),
            child: Container(
              padding: EdgeInsets.all(size.width * 0.004),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  width: 3,
                  color: isDark
                      ? AppColors.quickPlayFadedCenter
                      : AppColors.quickPlayBackground,
                ),
              ),
              child: Icon(
                Icons.arrow_back,
                color: AppColors.quickPlayFadedCenter,
                size: size.width * 0.01,
              ),
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ..._items.map((e) {
                final isActive = active.isNotEmpty && e.$1 == active;
                return Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: GestureDetector(
                    onTap: () => context.go(e.$2),
                    child: Text(
                      e.$1,
                      style: isActive ? textStyleActive : textStyleInactive,
                    ),
                  ),
                );
              }),
            ],
          ),
        ],
      ),
    );
  }

  String _activeKey(String path) {
    if (path.startsWith('/quickplay')) return 'quickplay';
    if (path.startsWith('/collection')) return 'collection';
    if (path.startsWith('/marketplace')) return 'marketplace';
    if (path.startsWith('/social')) return 'social';
    if (path.startsWith('/vectr')) return 'vectr';
    if (path.startsWith('/settings')) return '';
    return 'quickplay';
  }
}
