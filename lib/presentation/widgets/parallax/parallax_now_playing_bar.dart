import 'package:flutter/material.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';

class ParallaxNowPlayingBar extends StatelessWidget {
  const ParallaxNowPlayingBar({super.key, required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final iconMuted = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final textPrimary =
        isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final trackBg = isDark ? Colors.white : Colors.black87;

    return Container(
      height: 88,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            ParallaxTokens.accentPink.withValues(alpha: isDark ? 0.22 : 0.12),
            Colors.transparent,
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(Icons.phone_iphone, color: iconMuted, size: 20),
                const SizedBox(width: 16),
                Icon(Icons.album, color: iconMuted, size: 20),
                const SizedBox(width: 16),
                Icon(Icons.format_list_bulleted, color: iconMuted, size: 20),
              ],
            ),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        color: const Color(0xFFE09050),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'Feel So Numb',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: textPrimary,
                                      fontFamily: ParallaxTokens.fontFamily,
                                    ),
                                  ),
                                ),
                                Icon(Icons.favorite_border, size: 14, color: iconMuted),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Text(
                                  '3:01',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: iconMuted,
                                    fontFamily: ParallaxTokens.fontFamily,
                                  ),
                                ),
                                Expanded(
                                  child: SliderTheme(
                                    data: SliderTheme.of(context).copyWith(
                                      thumbShape:
                                          const RoundSliderThumbShape(enabledThumbRadius: 0),
                                      trackHeight: 2,
                                      activeTrackColor: trackBg,
                                      inactiveTrackColor:
                                          trackBg.withValues(alpha: isDark ? 0.25 : 0.2),
                                    ),
                                    child: Slider(
                                      value: 0.8,
                                      onChanged: (_) {},
                                    ),
                                  ),
                                ),
                                Text(
                                  '-0:36',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: iconMuted,
                                    fontFamily: ParallaxTokens.fontFamily,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Row(
              children: [
                Icon(Icons.shuffle, size: 18, color: iconMuted),
                const SizedBox(width: 12),
                Icon(Icons.repeat, size: 18, color: ParallaxTokens.accentPink),
                const SizedBox(width: 12),
                Icon(Icons.skip_previous, size: 26, color: textPrimary),
                const SizedBox(width: 8),
                Icon(Icons.pause_circle_outline, size: 40, color: textPrimary),
                const SizedBox(width: 8),
                Icon(Icons.skip_next, size: 26, color: textPrimary),
                const SizedBox(width: 12),
                Icon(Icons.graphic_eq, size: 18, color: ParallaxTokens.accentPink),
                const SizedBox(width: 8),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const SizedBox(height: 18),
                    Text(
                      'VOLUME 50',
                      style: TextStyle(
                        fontSize: 9,
                        color: iconMuted,
                        fontFamily: ParallaxTokens.fontFamily,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
