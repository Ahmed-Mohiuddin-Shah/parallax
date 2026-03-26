import 'package:flutter/material.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';

class MiniPlayerScreen extends StatelessWidget {
  const MiniPlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        decoration: BoxDecoration(border: Border.all(color: Colors.white24)),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
              child: Row(
                children: [
                  Container(
                    width: 28,
                    height: 4,
                    decoration: const BoxDecoration(
                      gradient: AppColors.accentGradient,
                    ),
                  ),
                  const Spacer(),
                  Icon(Icons.minimize, color: Colors.white38, size: 16),
                  const SizedBox(width: 8),
                  Icon(Icons.crop_square, color: Colors.white38, size: 16),
                  const SizedBox(width: 8),
                  Icon(Icons.close, color: Colors.white38, size: 16),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Column(
                children: [
                  Text(
                    'AUDIOSLAVE',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      letterSpacing: 1,
                      fontFamily: ParallaxTokens.fontFamily,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'OUT OF EXILE',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 11,
                      letterSpacing: 1,
                      fontFamily: ParallaxTokens.fontFamily,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: AspectRatio(
                aspectRatio: 1,
                child: Container(
                  color: Colors.grey.shade900,
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.waves,
                    color: Colors.white24,
                    size: 64,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const Text(
                    '3:42',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                      fontFamily: ParallaxTokens.fontFamily,
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Container(height: 2, color: Colors.white54),
                    ),
                  ),
                  const Text(
                    '-0:51',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                      fontFamily: ParallaxTokens.fontFamily,
                    ),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 12, 20, 8),
              child: Text(
                'Your Time Has Come',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontFamily: ParallaxTokens.fontFamily,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Reinventing Your Exit',
                    style: TextStyle(
                      color: Colors.white38,
                      fontSize: 11,
                      fontFamily: ParallaxTokens.fontFamily,
                    ),
                  ),
                  Text(
                    'Mercy Me',
                    style: TextStyle(
                      color: Colors.white24,
                      fontSize: 11,
                      fontFamily: ParallaxTokens.fontFamily,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Icon(Icons.shuffle, color: Colors.white54, size: 18),
                  Icon(Icons.skip_previous, color: Colors.white, size: 22),
                  Icon(
                    Icons.pause_circle_outline,
                    color: Colors.white,
                    size: 36,
                  ),
                  Icon(Icons.skip_next, color: Colors.white, size: 22),
                  Icon(Icons.repeat, color: Colors.white54, size: 18),
                  Icon(Icons.volume_up, color: Colors.white54, size: 18),
                  Icon(Icons.favorite_border, color: Colors.white54, size: 18),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
