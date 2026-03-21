import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';

class NowPlayingScreen extends StatelessWidget {
  const NowPlayingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          _MosaicBackground(),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  const Color(0xCC3D2814),
                  const Color(0xCC1A0F2E),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => context.pop(),
                        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white70, size: 18),
                      ),
                      const Spacer(),
                      Text(
                        'HELP',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.white.withValues(alpha: 0.7),
                          fontFamily: ParallaxTokens.fontFamily,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white, width: 2),
                          color: Colors.black26,
                        ),
                        alignment: Alignment.center,
                        child: const Icon(Icons.album, color: Colors.white54, size: 48),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'AUDIOSLAVE',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                letterSpacing: 1,
                                fontFamily: ParallaxTokens.fontFamily,
                              ),
                            ),
                            Text(
                              'OUT OF EXILE',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w300,
                                color: Colors.white.withValues(alpha: 0.9),
                                letterSpacing: 1,
                                fontFamily: ParallaxTokens.fontFamily,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Your Time Has Come',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w300,
                                color: Colors.white,
                                fontFamily: ParallaxTokens.fontFamily,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Icon(Icons.favorite_border, color: Colors.white.withValues(alpha: 0.8)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'YOUR TIME HAS COME',
                    style: TextStyle(
                      fontSize: 10,
                      letterSpacing: 1,
                      color: Colors.white.withValues(alpha: 0.8),
                      fontFamily: ParallaxTokens.fontFamily,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        '3:15',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white.withValues(alpha: 0.85),
                          fontFamily: ParallaxTokens.fontFamily,
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Container(height: 2, color: Colors.white54),
                        ),
                      ),
                      Text(
                        '-0:58',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white.withValues(alpha: 0.85),
                          fontFamily: ParallaxTokens.fontFamily,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'VOLUME 50',
                      style: TextStyle(
                        fontSize: 9,
                        color: Colors.white.withValues(alpha: 0.6),
                        fontFamily: ParallaxTokens.fontFamily,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MosaicBackground extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 8,
        mainAxisSpacing: 2,
        crossAxisSpacing: 2,
      ),
      itemCount: 64,
      itemBuilder: (context, i) {
        final hue = (i * 17) % 360;
        return Container(color: HSVColor.fromAHSV(0.35, hue.toDouble(), 0.35, 0.25).toColor());
      },
    );
  }
}
