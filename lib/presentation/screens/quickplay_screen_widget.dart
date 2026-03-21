import 'package:flutter/material.dart';

class QuickPlayScreenWidget extends StatelessWidget {
  const QuickPlayScreenWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Main Body Layout
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TopNavigationBar(),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(left: 40, top: 20),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildPinsSection(),
                      const SizedBox(width: 50),
                      _buildWelcomeSection(),
                      const SizedBox(width: 50),
                      _buildNewSection(),
                      const SizedBox(width: 50),
                      _buildHistorySection(),
                      const SizedBox(width: 100), // End padding
                    ],
                  ),
                ),
              ),
              const BottomPlayerBar(),
            ],
          ),
        ],
      ),
    );
  }

  // --- SECTIONS ---

  Widget _buildPinsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'pins'),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Placeholder for the empty grid boxes
            SizedBox(
              width: 150,
              height: 150,
              child: GridView.builder(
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
            const SizedBox(width: 15),
            const SizedBox(
              width: 150,
              child: Text(
                'To add something to Quickplay, right-click it and select Pin to Quickplay.',
                style: TextStyle(color: Colors.white54, fontSize: 12),
                textAlign: TextAlign.right,
              ),
            )
          ],
        )
      ],
    );
  }

  Widget _buildWelcomeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'welcome', color: Color(0xFFE8117F)),
        const SizedBox(height: 10),
        const SizedBox(
          width: 300,
          child: Text(
            'Click any item in Quickplay to dive right in. Or start building your collection at Zune Music Marketplace with a free Zune Music Pass trial.',
            style: TextStyle(color: Colors.white, fontSize: 13),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            _buildCircularAction(Icons.queue_music, 'GO TO YOUR\nCOLLECTION'),
            const SizedBox(width: 20),
            _buildCircularAction(Icons.shopping_cart, 'SHOP FOR MUSIC\n& VIDEOS'),
            const SizedBox(width: 20),
            _buildCircularAction(Icons.credit_card, '0-DAY FREE TRIAL',
                iconColor: const Color(0xFFE8117F)),
          ],
        )
      ],
    );
  }

  Widget _buildCircularAction(IconData icon, String label, {Color iconColor = Colors.white}) {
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
          ),
        )
      ],
    );
  }

  Widget _buildNewSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'new'),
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
            )
          ],
        )
      ],
    );
  }

  Widget _buildHistorySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'history'),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAlbumArtPlaceholder('WWF Tough Enough', 150, color: Colors.orange[900]),
            const SizedBox(width: 5),
            Column(
              children: [
                _buildAlbumArtPlaceholder('Rob Zombie', 72, color: Colors.teal[900]),
                const SizedBox(height: 5),
                _buildAlbumArtPlaceholder('Wolfmother', 72, color: Colors.blueGrey[900]),
              ],
            ),
            const SizedBox(width: 5),
            _buildAlbumArtPlaceholder('Papa Roach', 72, color: Colors.white24),
          ],
        )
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
        style: const TextStyle(fontSize: 10),
        textAlign: TextAlign.center,
      ),
    );
  }
}

// --- REUSABLE WIDGETS ---

class SectionHeader extends StatelessWidget {
  final String title;
  final Color color;

  const SectionHeader({super.key, required this.title, this.color = Colors.white54});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 42,
        fontWeight: FontWeight.w200, // Thin font weight crucial for Metro UI
        color: color,
        letterSpacing: -1.0,
      ),
    );
  }
}

class TopNavigationBar extends StatelessWidget {
  const TopNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              const Icon(Icons.arrow_back_ios, size: 16, color: Colors.white54),
              const SizedBox(width: 20),
              const Text(
                'quickplay',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w300),
              ),
              const SizedBox(width: 15),
              _buildNavText('collection'),
              _buildNavText('marketplace'),
              _buildNavText('social'),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  const Text('SETTINGS', style: TextStyle(fontSize: 10, color: Colors.white54)),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text('|', style: TextStyle(fontSize: 10, color: Colors.white54)),
                  ),
                  const Text('HELP', style: TextStyle(fontSize: 10, color: Colors.white54)),
                  const SizedBox(width: 20),
                  const Text('SIGN IN', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                  const SizedBox(width: 10),
                  Container(width: 20, height: 20, color: const Color(0xFFE8117F)), // Placeholder logo
                ],
              ),
              const Text('CREATE NEW ACCOUNT', style: TextStyle(fontSize: 10, color: Colors.white54)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildNavText(String text) {
    return Padding(
      padding: const EdgeInsets.only(right: 15.0),
      child: Text(
        text,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w200, color: Colors.white38),
      ),
    );
  }
}

class BottomPlayerBar extends StatelessWidget {
  const BottomPlayerBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            const Color(0xFFE8117F).withOpacity(0.2), // The subtle pink glow at the bottom
            Colors.transparent,
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left Icons
            Row(
              children: const [
                Icon(Icons.phone_iphone, color: Colors.white54),
                SizedBox(width: 15),
                Icon(Icons.album, color: Colors.white54),
                SizedBox(width: 15),
                Icon(Icons.format_list_bulleted, color: Colors.white54),
              ],
            ),
            // Center Player Info
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  color: Colors.orange, // Placeholder for track art
                ),
                const SizedBox(width: 15),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Text('Feel So Numb', style: TextStyle(fontSize: 12)),
                        SizedBox(width: 150),
                        Icon(Icons.favorite_border, size: 14, color: Colors.white54),
                      ],
                    ),
                    const SizedBox(height: 5),
                    SizedBox(
                      width: 250,
                      child: Row(
                        children: [
                          const Text('3:01', style: TextStyle(fontSize: 10, color: Colors.white54)),
                          Expanded(
                            child: SliderTheme(
                              data: SliderTheme.of(context).copyWith(
                                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 0.0),
                                trackHeight: 2.0,
                                activeTrackColor: Colors.white,
                                inactiveTrackColor: Colors.white24,
                              ),
                              child: Slider(value: 0.8, onChanged: (val) {}),
                            ),
                          ),
                          const Text('-0:36', style: TextStyle(fontSize: 10, color: Colors.white54)),
                        ],
                      ),
                    )
                  ],
                ),
              ],
            ),
            // Right Playback Controls
            Row(
              children: const [
                Icon(Icons.shuffle, size: 16, color: Colors.white54),
                SizedBox(width: 15),
                Icon(Icons.repeat, size: 16, color: Color(0xFFE8117F)),
                SizedBox(width: 15),
                Icon(Icons.skip_previous, size: 24, color: Colors.white),
                SizedBox(width: 10),
                Icon(Icons.pause_circle_outline, size: 36, color: Colors.white),
                SizedBox(width: 10),
                Icon(Icons.skip_next, size: 24, color: Colors.white),
                SizedBox(width: 15),
                Icon(Icons.volume_up, size: 16, color: Color(0xFFE8117F)),
              ],
            )
          ],
        ),
      ),
    );
  }
}