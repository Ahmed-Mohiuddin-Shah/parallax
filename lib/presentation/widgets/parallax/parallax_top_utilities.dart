import 'package:flutter/material.dart';
import 'package:parallax/configs/utils/utils.dart';
import 'package:parallax/presentation/widgets/parallax/parallax_search_field.dart';

class ParallaxTopUtilities extends StatelessWidget {
  const ParallaxTopUtilities({
    super.key,
    required this.isDark,
    this.showSearch = true,
  });

  final bool isDark;
  final bool showSearch;

  @override
  Widget build(BuildContext context) {
    final Size size = XUtils.getDimensions(context);
    return (showSearch)
        ? Padding(
            padding: EdgeInsets.only(
              top: size.height * 0.03,
              bottom: size.height * 0.02,
              right: size.width * 0.02,
              left: size.width * 0.02,
            ),
            child: ParallaxSearchField(isDark: isDark),
          )
        : SizedBox.shrink();
  }
}
