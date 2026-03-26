import 'package:flutter/material.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';

class ParallaxSearchField extends StatelessWidget {
  const ParallaxSearchField({super.key, this.isDark = false});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final border = isDark ? Colors.white24 : const Color(0xFFCCCCCC);
    final hint = isDark ? AppColors.textInactiveDark : AppColors.textInactiveLight;

    return SizedBox(
      width: 220,
      height: 28,
      child: TextField(
        style: TextStyle(
          fontSize: 11,
          color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
          fontFamily: ParallaxTokens.fontFamily,
        ),
        decoration: InputDecoration(
          hintText: 'SEARCH',
          hintStyle: TextStyle(
            fontSize: 11,
            color: hint,
            fontFamily: ParallaxTokens.fontFamily,
            letterSpacing: 0.5,
          ),
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          suffixIcon: Icon(
            Icons.search,
            size: 16,
            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
          ),
          suffixIconConstraints: const BoxConstraints(minWidth: 32, minHeight: 24),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: border),
            borderRadius: BorderRadius.zero,
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: border),
            borderRadius: BorderRadius.zero,
          ),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: border),
            borderRadius: BorderRadius.zero,
          ),
        ),
      ),
    );
  }
}
