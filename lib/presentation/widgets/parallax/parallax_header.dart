import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';
import 'package:parallax/configs/globals.dart';
import 'package:parallax/configs/utils/utils.dart';
import 'package:parallax/features/vectr/application/vectr_cubits.dart';
import 'package:parallax/presentation/widgets/parallax/parallax_collection_sub_nav.dart';
import 'package:parallax/presentation/widgets/parallax/parallax_gradient_accent.dart';
import 'package:parallax/presentation/widgets/parallax/parallax_logo_mark.dart';
import 'package:parallax/presentation/widgets/parallax/parallax_main_nav.dart';
import 'package:parallax/presentation/widgets/parallax/parallax_social_sub_nav.dart';
import 'package:parallax/presentation/widgets/parallax/parallax_top_utilities.dart';
import 'package:parallax/presentation/widgets/parallax/parallax_window_controls_widget.dart';
import 'package:parallax/routes/app_routes.dart';

class ParallaxHeader extends StatelessWidget {
  const ParallaxHeader({super.key, required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    final showCollectionSub = path.startsWith('/collection');
    final showSocialSub = path.startsWith('/social');
    final showMusicViewNav = path.startsWith('/collection/music/');
    final isAuthenticated = context.select<AuthCubit, bool>(
      (cubit) => cubit.state.isAuthenticated,
    );

    final Size size = XUtils.getDimensions(context);
    final padding = XUtils.getSafeAreaPadding(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.max,
      children: [
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: size.width * 0.03,
          children: [
            Padding(
              padding: EdgeInsets.only(top: padding.top),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () => context.go(AppRoutes.settings),
                    child: Text(
                      'SETTINGS',
                      style: TextStyle(
                        fontSize: 10,
                        color: isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight,
                        fontFamily: ParallaxTokens.fontFamily,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      '|',
                      style: TextStyle(
                        fontSize: 10,
                        color: isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight,
                      ),
                    ),
                  ),
                  Text(
                    'HELP',
                    style: TextStyle(
                      fontSize: 10,
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight,
                      fontFamily: ParallaxTokens.fontFamily,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: size.width * 0.01,
              children: [
                Padding(
                  padding: EdgeInsetsGeometry.only(top: padding.top),
                  child: GestureDetector(
                    onTap: () => context.go(
                      isAuthenticated ? AppRoutes.vectr : AppRoutes.signIn,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Text(
                          isAuthenticated ? 'VECTR' : 'SIGN IN',
                          style: TextStyle(
                            fontSize: AppGlobals.dts.fs14,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? AppColors.textPrimaryDark
                                : AppColors.textPrimaryLight,
                            fontFamily: ParallaxTokens.fontFamily,
                            letterSpacing: 0.5,
                          ),
                        ),
                        Text(
                          isAuthenticated
                              ? 'ACCOUNT ACTIVE'
                              : 'CREATE NEW ACCOUNT',
                          style: TextStyle(
                            fontSize: AppGlobals.dts.fs10,
                            color: AppColors.textSecondaryLight,
                            fontFamily: ParallaxTokens.fontFamily,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                ParallaxLogoMark(
                  size: size.height * 0.05,
                  paddingTop: padding.top,
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(top: padding.top),
              child: const ParallaxWindowControlsWidget(),
            ),
          ],
        ),
        Row(
          spacing: size.width * 0.015,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(top: size.height * 0.01),
              child: ParallaxGradientAccent(
                width: size.width * 0.01,
                height: size.height * 0.08,
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: ParallaxMainNav(isDark: isDark)),
                      ParallaxTopUtilities(isDark: isDark, showSearch: true),
                    ],
                  ),
                  ParallaxCollectionSubNav(
                    showMusicViewNav: showMusicViewNav,
                    showCollectionSub: showCollectionSub,
                  ),
                  if (showSocialSub) const ParallaxSocialSubNav(),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
