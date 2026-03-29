import 'package:flutter/material.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';

class CollectionMusicScreen extends StatelessWidget {
  const CollectionMusicScreen({super.key, required this.view});

  final String view;

  static const _artists = [
    'Alkaline Trio',
    'Andrew Foy',
    'Audioslave',
    'Fall Out Boy',
    'Nickelback',
    'Papa Roach',
    'Rob Zombie',
    'Wolfmother',
    'Alkaline Trio',
    'Andrew Foy',
    'Audioslave',
    'Fall Out Boy',
    'Nickelback',
    'Papa Roach',
    'Rob Zombie',
    'Wolfmother',
    'Alkaline Trio',
    'Andrew Foy',
    'Audioslave',
    'Fall Out Boy',
    'Nickelback',
    'Papa Roach',
    'Rob Zombie',
    'Wolfmother',
  ];

  static const _songs = [
    '7 Minutes In Heaven',
    'At My Worst',
    'Believe It or Not',
    'Feel So Numb',
    'Mercy Me',
    'Reinventing Your Exit',
    'Your Time Has Come',
    '7 Minutes In Heaven',
    'At My Worst',
    'Believe It or Not',
    'Feel So Numb',
    'Mercy Me',
    'Reinventing Your Exit',
    'Your Time Has Come',
    '7 Minutes In Heaven',
    'At My Worst',
    'Believe It or Not',
    'Feel So Numb',
    'Mercy Me',
    'Reinventing Your Exit',
    'Your Time Has Come',
  ];

  @override
  Widget build(BuildContext context) {
    if (view != 'artists') {
      return Padding(
        padding: const EdgeInsets.all(48),
        child: Text(
          '${view.toUpperCase()} — placeholder layout',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w300,
            fontFamily: ParallaxTokens.fontFamily,
            color: AppColors.textSecondaryLight,
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 16, 24, 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: _ColumnBlock(
              title: '8 ARTISTS A-Z',
              child: ListView.separated(
                primary: false,
                itemCount: _artists.length,
                separatorBuilder: (context, index) => Divider(
                  key: ValueKey('a-$index'),
                  height: 1,
                  color: const Color(0xFFEEEEEE),
                ),
                itemBuilder: (context, i) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text(
                    _artists[i],
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w300,
                      color: AppColors.textSecondaryLight,
                      fontFamily: ParallaxTokens.fontFamily,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const VerticalDivider(width: 1, color: Color(0xFFEEEEEE)),
          Expanded(
            flex: 5,
            child: _ColumnBlock(
              title: '12 ALBUMS BY DATE ADDED',
              child: GridView.builder(
                primary: false,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.72,
                ),
                itemCount: 8,
                itemBuilder: (context, i) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Container(
                          color: Color.fromARGB(
                            255,
                            32 + i * 6,
                            32 + i * 5,
                            32 + i * 4,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Album ${i + 1}',
                            style: const TextStyle(
                              fontSize: 10,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Placeholder Title',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          fontFamily: ParallaxTokens.fontFamily,
                        ),
                      ),
                      Text(
                        _artists[i % _artists.length],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 10,
                          color: AppColors.textSecondaryLight,
                          fontFamily: ParallaxTokens.fontFamily,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          const VerticalDivider(width: 1, color: Color(0xFFEEEEEE)),
          Expanded(
            flex: 2,
            child: _ColumnBlock(
              title: '7 SONGS A-Z',
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 14,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.phone_iphone,
                    size: 14,
                    color: Colors.grey.shade400,
                  ),
                ],
              ),
              child: ListView.separated(
                primary: false,
                itemCount: _songs.length,
                separatorBuilder: (context, index) => Divider(
                  key: ValueKey('a-$index'),
                  height: 1,
                  color: const Color(0xFFEEEEEE),
                ),
                itemBuilder: (context, i) {
                  final playing = _songs[i] == 'Feel So Numb';
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            _songs[i],
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w300,
                              color: playing
                                  ? AppColors.accentPink
                                  : AppColors.textSecondaryLight,
                              fontFamily: ParallaxTokens.fontFamily,
                            ),
                          ),
                        ),
                        if (i.isEven)
                          Icon(
                            Icons.favorite_border,
                            size: 14,
                            color: Colors.grey.shade300,
                          ),
                        if (playing) ...[
                          const SizedBox(width: 6),
                          Icon(
                            Icons.graphic_eq,
                            size: 14,
                            color: AppColors.accentPink,
                          ),
                        ],
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ColumnBlock extends StatelessWidget {
  const _ColumnBlock({required this.title, required this.child, this.trailing});

  final String title;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.4,
                  fontFamily: ParallaxTokens.fontFamily,
                ),
              ),
            ),
            ?trailing,
          ],
        ),
        const SizedBox(height: 12),
        Expanded(
          child: child,
        ),
      ],
    );
  }
}
