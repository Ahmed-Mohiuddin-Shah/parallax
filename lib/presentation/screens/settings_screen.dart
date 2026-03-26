import 'package:flutter/material.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  int _topTab = 0;
  int _sidebar = 0;

  static const _topTabs = ['SOFTWARE', 'DEVICE', 'ACCOUNT'];
  static const _sidebarItems = [
    'COLLECTION',
    'FILE TYPES',
    'FEEDBACK PROGRAM',
    'PODCASTS',
    'DISPLAY',
    'PICTURES',
    'RIP',
    'BURN',
    'METADATA AND RATINGS',
    'GENERAL',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 8, 32, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'settings',
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.w200,
              fontFamily: ParallaxTokens.fontFamily,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: List.generate(_topTabs.length, (i) {
              final on = i == _topTab;
              return Padding(
                padding: const EdgeInsets.only(right: 20),
                child: GestureDetector(
                  onTap: () => setState(() => _topTab = i),
                  child: Text(
                    _topTabs[i],
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: on ? FontWeight.w600 : FontWeight.w300,
                      color: on
                          ? AppColors.textPrimaryLight
                          : AppColors.textSecondaryLight,
                      fontFamily: ParallaxTokens.fontFamily,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              );
            }),
          ),
          const Divider(height: 32),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 200,
                  child: ListView.builder(
                    itemCount: _sidebarItems.length,
                    itemBuilder: (context, i) {
                      final on = i == _sidebar;
                      return InkWell(
                        onTap: () => setState(() => _sidebar = i),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                          child: Row(
                            children: [
                              if (on)
                                const Icon(Icons.arrow_right, size: 16)
                              else
                                const SizedBox(width: 16),
                              Expanded(
                                child: Text(
                                  _sidebarItems[i],
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: on ? FontWeight.w600 : FontWeight.w400,
                                    fontFamily: ParallaxTokens.fontFamily,
                                    letterSpacing: 0.3,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const VerticalDivider(width: 1),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 24),
                    child: _CollectionPane(),
                  ),
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              _ChromeButton(label: 'OK', onPressed: () {}),
              const SizedBox(width: 12),
              _ChromeButton(label: 'CANCEL', onPressed: () {}),
            ],
          ),
        ],
      ),
    );
  }
}

class _CollectionPane extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Windows Libraries',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w400,
              fontFamily: ParallaxTokens.fontFamily,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Placeholder: libraries determine how Parallax finds media on this device.',
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textSecondaryLight,
              fontFamily: ParallaxTokens.fontFamily,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _libraryColumn()),
              const SizedBox(width: 32),
              Expanded(child: _libraryColumn(right: true)),
            ],
          ),
          const SizedBox(height: 32),
          _footerAction('Restore media previously removed…', 'RESTORE'),
          const SizedBox(height: 16),
          _footerAction('Manage Parallax folders separately…', 'MANAGE SEPARATELY'),
        ],
      ),
    );
  }

  Widget _libraryColumn({bool right = false}) {
    final items = right
        ? [
            ('Videos', r'Videos (C:\Users\you\Videos)'),
            ('Podcasts', r'My Podcasts (C:\Users\you\Podcasts)'),
          ]
        : [
            ('Music', r'Music (C:\Users\you\Music)'),
            ('Pictures', r'Pictures (C:\Users\you\Pictures)'),
          ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items
          .map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          e.$1,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontFamily: ParallaxTokens.fontFamily,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          e.$2,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondaryLight,
                            fontFamily: ParallaxTokens.fontFamily,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _ChromeButton(label: 'MANAGE', onPressed: () {}),
                ],
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _footerAction(String text, String button) {
    return Row(
      children: [
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 13, fontFamily: ParallaxTokens.fontFamily),
          ),
        ),
        _ChromeButton(label: button, onPressed: () {}),
      ],
    );
  }
}

class _ChromeButton extends StatelessWidget {
  const _ChromeButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.textPrimaryLight,
        side: const BorderSide(color: Color(0xFFCCCCCC)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.4,
          fontFamily: ParallaxTokens.fontFamily,
        ),
      ),
    );
  }
}
