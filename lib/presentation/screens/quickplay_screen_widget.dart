import 'package:flutter/material.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';
import 'package:parallax/configs/globals.dart';
import 'package:parallax/configs/utils/utils.dart';
import 'package:parallax/presentation/widgets/parallax/parallax_section_header.dart';
import 'package:parallax/presentation/widgets/quickplay/compact_zune_quickplay.dart';

class QuickPlayScreenWidget extends StatelessWidget {
  const QuickPlayScreenWidget({super.key});

  @override
  Widget build(BuildContext context) {
    if (XUtils.isCompactLayout(context)) {
      return const CompactZuneQuickPlay();
    }

    final Size size = XUtils.getDimensions(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.only(
              left: size.width * 0.04,
              top: size.height * 0.02,
            ),
            child: Column(
              spacing: size.height * 0.02,
              children: [
                Row(
                  spacing: size.width * 0.02,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildPinsSection(context),
                    _buildWelcomeSection(),
                    _buildNewSection(),
                    _buildHistorySection(),
                  ],
                ),
                _buildSmartDjStrip(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPinsSection(BuildContext context) {
    final Size size = XUtils.getDimensions(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const ParallaxSectionHeader(title: 'pins'),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: size.width * 0.001,
          children: [
            SizedBox(
              width: size.height * 0.25,
              height: size.height * 0.25,
              child: GridView.builder(
                padding: EdgeInsets.all(0),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 2,
                  mainAxisSpacing: 2,
                ),
                itemCount: 4,
                itemBuilder: (context, index) => Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white24, width: 1),
                  ),
                ),
              ),
            ),
            Container(
              width: size.height * 0.2,
              height: size.height * 0.15,
              padding: EdgeInsets.all(size.width * 0.01),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.06),
                border: Border.all(color: Colors.white24, width: 1),
              ),
              child: Text(
                'To add something to Quickplay, right-click it and select Pin to Quickplay.',
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: AppGlobals.dts.fs14,
                  fontFamily: ParallaxTokens.fontFamily,
                ),
                textAlign: TextAlign.right,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildWelcomeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ParallaxSectionHeader(
          title: 'welcome',
          color: ParallaxTokens.accentPink,
        ),
        const SizedBox(height: 10),
        const SizedBox(
          width: 300,
          child: Text(
            'Click any item in Quickplay to dive right in. Or start building your collection at Parallax Music Marketplace with a Parallax Music Pass trial (placeholder).',
            style: TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontFamily: ParallaxTokens.fontFamily,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            _buildCircularAction(Icons.queue_music, 'GO TO YOUR\nCOLLECTION'),
            const SizedBox(width: 20),
            _buildCircularAction(
              Icons.shopping_cart,
              'SHOP FOR MUSIC\n& VIDEOS',
            ),
            const SizedBox(width: 20),
            _buildCircularAction(
              Icons.credit_card,
              '0-DAY FREE TRIAL',
              iconColor: ParallaxTokens.accentPink,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCircularAction(
    IconData icon,
    String label, {
    Color iconColor = Colors.white,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white38, width: 2),
          ),
          child: Icon(icon, color: iconColor, size: 28),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
            fontFamily: ParallaxTokens.fontFamily,
          ),
        ),
      ],
    );
  }

  Widget _buildNewSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ParallaxSectionHeader(title: 'new'),
        const SizedBox(height: 10),
        Row(
          children: [
            _buildAlbumArtPlaceholder('Papa Roach', 150),
            const SizedBox(width: 5),
            Column(
              children: [
                Row(
                  children: [
                    _buildAlbumArtPlaceholder('Album 1', 72),
                    const SizedBox(width: 5),
                    _buildAlbumArtPlaceholder('Album 2', 72),
                  ],
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    _buildAlbumArtPlaceholder('Album 3', 72),
                    const SizedBox(width: 5),
                    _buildAlbumArtPlaceholder('Album 4', 72),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHistorySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ParallaxSectionHeader(title: 'history'),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAlbumArtPlaceholder(
              'WWF Tough Enough',
              150,
              color: Colors.orange[900],
            ),
            const SizedBox(width: 5),
            Column(
              children: [
                _buildAlbumArtPlaceholder(
                  'Rob Zombie',
                  72,
                  color: Colors.teal[900],
                ),
                const SizedBox(height: 5),
                _buildAlbumArtPlaceholder(
                  'Wolfmother',
                  72,
                  color: Colors.blueGrey[900],
                ),
              ],
            ),
            const SizedBox(width: 5),
            _buildAlbumArtPlaceholder('Papa Roach', 72, color: Colors.white24),
          ],
        ),
      ],
    );
  }

  Widget _buildSmartDjStrip() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ParallaxSectionHeader(title: 'smart dj'),
        const SizedBox(height: 12),
        Row(
          children: List.generate(
            4,
            (i) => Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Container(
                width: 96,
                height: 96,
                color: Colors.white.withValues(alpha: 0.06),
                alignment: Alignment.center,
                child: Text(
                  'ADD AN\nARTIST',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 9,
                    color: Colors.white.withValues(alpha: 0.25),
                    fontFamily: ParallaxTokens.fontFamily,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAlbumArtPlaceholder(String title, double size, {Color? color}) {
    return Container(
      width: size,
      height: size,
      color: color ?? Colors.grey[800],
      alignment: Alignment.center,
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 10,
          fontFamily: ParallaxTokens.fontFamily,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
