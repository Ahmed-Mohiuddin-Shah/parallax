import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';
import 'package:parallax/routes/app_routes.dart';

/// Zune-style two-page horizontal home: quickplay tiles + menu peek.
///
/// Route transitions for compact layout are defined in [router.dart] (`_compactPage`).
class CompactZuneQuickPlay extends StatefulWidget {
  const CompactZuneQuickPlay({super.key});

  @override
  State<CompactZuneQuickPlay> createState() => _CompactZuneQuickPlayState();
}

class _CompactZuneQuickPlayState extends State<CompactZuneQuickPlay> {
  late final PageController _controller;

  static const double _viewportFraction = 0.88;
  static const double _inactiveScale = 0.88;

  @override
  void initState() {
    super.initState();
    _controller = PageController(viewportFraction: _viewportFraction);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double _scaleForIndex(int index) {
    if (!_controller.hasClients || !_controller.position.hasContentDimensions) {
      return index == 0 ? 1.0 : _inactiveScale;
    }
    final page = _controller.page ?? _controller.initialPage.toDouble();
    final t = (1.0 - (page - index).abs()).clamp(0.0, 1.0);
    return lerpDouble(_inactiveScale, 1.0, t)!;
  }

  Alignment _alignmentForIndex(int index) {
    return index == 0 ? Alignment.centerRight : Alignment.centerLeft;
  }

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: _controller,
      itemCount: 2,
      itemBuilder: (context, index) {
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final scale = _scaleForIndex(index);
            return Transform.scale(
              scale: scale,
              alignment: _alignmentForIndex(index),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: index == 0 ? _QuickplayTilesPage() : _MenuPage(),
              ),
            );
          },
        );
      },
    );
  }
}

class _QuickplayTilesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 1,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, i) => _tilePlaceholder(i),
              childCount: 6,
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Text(
              'new',
              style: TextStyle(
                color: AppColors.textPrimaryDark,
                fontSize: 28,
                fontWeight: FontWeight.w200,
                fontFamily: ParallaxTokens.fontFamily,
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverToBoxAdapter(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Container(
                      color: AppColors.mobileSurface,
                      alignment: Alignment.center,
                      child: Text(
                        'playlist',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.mobileTextSecondary,
                          fontSize: 11,
                          fontFamily: ParallaxTokens.fontFamily,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    children: [
                      AspectRatio(
                        aspectRatio: 1,
                        child: Container(
                          color: Colors.grey.shade800,
                          alignment: Alignment.bottomCenter,
                          padding: const EdgeInsets.all(6),
                          child: const Text(
                            'mix',
                            style: TextStyle(
                              fontSize: 10,
                              fontFamily: ParallaxTokens.fontFamily,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      AspectRatio(
                        aspectRatio: 1,
                        child: Container(
                          color: Colors.grey.shade700,
                          alignment: Alignment.bottomCenter,
                          padding: const EdgeInsets.all(6),
                          child: const Text(
                            'history',
                            style: TextStyle(
                              fontSize: 10,
                              fontFamily: ParallaxTokens.fontFamily,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 32)),
      ],
    );
  }

  Widget _tilePlaceholder(int i) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.mobileSurface,
        border: Border.all(color: AppColors.mobileDivider),
      ),
      alignment: Alignment.center,
      child: Text(
        i == 0 ? '103.5 HD' : 'pin ${i + 1}',
        style: TextStyle(
          color: i == 0 ? ParallaxTokens.accentPink : AppColors.mobileTextSecondary,
          fontSize: 12,
          fontWeight: FontWeight.w300,
          fontFamily: ParallaxTokens.fontFamily,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class _MenuPage extends StatelessWidget {
  static const _items = <({String label, String route})>[
    (label: 'music', route: AppRoutes.collectionDefault),
    (label: 'videos', route: AppRoutes.stubVideos),
    (label: 'pictures', route: AppRoutes.stubPictures),
    (label: 'radio', route: AppRoutes.stubRadio),
    (label: 'marketplace', route: AppRoutes.marketplace),
    (label: 'apps', route: AppRoutes.stubApps),
    (label: 'settings', route: AppRoutes.settings),
  ];

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.mobileBackground,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(24, 24, 48, 24),
        physics: const BouncingScrollPhysics(),
        itemCount: _items.length,
        separatorBuilder: (_, _) => const Divider(
          height: 1,
          color: AppColors.mobileDivider,
        ),
        itemBuilder: (context, i) {
          final item = _items[i];
          return InkWell(
            onTap: () => context.go(item.route),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(
                children: [
                  if (i == 0)
                    Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Icon(
                        Icons.play_circle_outline,
                        color: AppColors.textPrimaryDark,
                        size: 22,
                      ),
                    )
                  else
                    const SizedBox(width: 34),
                  Text(
                    item.label,
                    style: TextStyle(
                      color: AppColors.textPrimaryDark,
                      fontSize: i == 0 ? 26 : 22,
                      fontWeight: FontWeight.w200,
                      fontFamily: ParallaxTokens.fontFamily,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
