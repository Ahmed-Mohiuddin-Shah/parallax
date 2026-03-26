import 'package:flutter/material.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';
import 'package:parallax/presentation/widgets/parallax/parallax_empty_state_box.dart';

class CollectionLibraryScreen extends StatelessWidget {
  const CollectionLibraryScreen({super.key, required this.library});

  final String library;

  @override
  Widget build(BuildContext context) {
    final (title, link1, link2) = _copyFor(library);

    return Padding(
      padding: const EdgeInsets.fromLTRB(48, 32, 48, 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w300,
                    letterSpacing: 0.5,
                    color: AppColors.textPrimaryLight,
                    fontFamily: ParallaxTokens.fontFamily,
                  ),
                ),
                const SizedBox(height: 20),
                _ExternalStyleLink(label: link1),
                const SizedBox(height: 8),
                _ExternalStyleLink(label: link2),
              ],
            ),
          ),
          const ParallaxEmptyStateBox(),
        ],
      ),
    );
  }

  (String, String, String) _copyFor(String lib) {
    switch (lib) {
      case 'videos':
        return (
          'YOU HAVE NO VIDEOS IN YOUR COLLECTION',
          'update the folders you monitor for videos',
          'find videos at Parallax Video Marketplace',
        );
      case 'pictures':
        return (
          'YOU HAVE NO PICTURES IN YOUR COLLECTION',
          'add folders to monitor for pictures',
          'learn about picture collections',
        );
      case 'podcasts':
        return (
          'YOU HAVE NO PODCASTS IN YOUR COLLECTION',
          'find podcasts at Parallax Marketplace',
          'add a favorite podcast',
        );
      case 'channels':
        return (
          'YOU\'RE NOT SUBSCRIBED TO ANY CHANNELS',
          'find channels at Parallax Music Marketplace',
          'what\'s a channel?',
        );
      default:
        return (
          'NOTHING HERE YET',
          'open Parallax settings',
          'visit Parallax Marketplace',
        );
    }
  }
}

class _ExternalStyleLink extends StatelessWidget {
  const _ExternalStyleLink({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textSecondaryLight,
            fontFamily: ParallaxTokens.fontFamily,
          ),
        ),
        const SizedBox(width: 6),
        Icon(
          Icons.open_in_new,
          size: 12,
          color: AppColors.textSecondaryLight.withValues(alpha: 0.8),
        ),
      ],
    );
  }
}
