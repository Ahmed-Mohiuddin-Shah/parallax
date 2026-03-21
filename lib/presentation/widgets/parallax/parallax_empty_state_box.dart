import 'package:flutter/material.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';

/// Simple gradient “open box” placeholder (Zune empty-state graphic stub).
class ParallaxEmptyStateBox extends StatelessWidget {
  const ParallaxEmptyStateBox({super.key, this.size = 180});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size * 0.85,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            right: -24,
            top: size * 0.15,
            child: Row(
              children: List.generate(
                8,
                (i) => Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: Container(
                    width: 4,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.withValues(alpha: 0.25 + i * 0.04),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ),
          ),
          CustomPaint(
            size: Size(size, size * 0.85),
            painter: _IsometricBoxPainter(),
          ),
        ],
      ),
    );
  }
}

class _IsometricBoxPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final top = Path()
      ..moveTo(w * 0.5, 0)
      ..lineTo(w, h * 0.22)
      ..lineTo(w * 0.5, h * 0.44)
      ..lineTo(0, h * 0.22)
      ..close();
    final left = Path()
      ..moveTo(0, h * 0.22)
      ..lineTo(w * 0.5, h * 0.44)
      ..lineTo(w * 0.5, h)
      ..lineTo(0, h * 0.78)
      ..close();
    final right = Path()
      ..moveTo(w * 0.5, h * 0.44)
      ..lineTo(w, h * 0.22)
      ..lineTo(w, h * 0.78)
      ..lineTo(w * 0.5, h)
      ..close();

    final topPaint = Paint()
      ..shader = const LinearGradient(
        colors: [ParallaxTokens.accentPinkDeep, ParallaxTokens.accentOrange],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    final sidePaint = Paint()
      ..shader = LinearGradient(
        colors: [
          ParallaxTokens.accentPink.withValues(alpha: 0.85),
          ParallaxTokens.accentOrange.withValues(alpha: 0.7),
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    final innerPaint = Paint()..color = const Color(0xFF6B0D3A);

    canvas.drawPath(left, sidePaint);
    canvas.drawPath(right, sidePaint);
    canvas.drawPath(top, topPaint);
    final inner = Path()
      ..moveTo(w * 0.5, h * 0.18)
      ..lineTo(w * 0.78, h * 0.28)
      ..lineTo(w * 0.5, h * 0.38)
      ..lineTo(w * 0.22, h * 0.28)
      ..close();
    canvas.drawPath(inner, innerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
