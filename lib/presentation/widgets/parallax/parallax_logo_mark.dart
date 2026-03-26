import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:parallax/configs/constants/colors.dart';

class ParallaxLogoMark extends StatelessWidget {
  const ParallaxLogoMark({super.key, this.size = 20, this.paddingTop = 0});

  final double size;
  final double paddingTop;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size + paddingTop,
      padding: EdgeInsets.only(
        left: size * 0.09,
        right: size * 0.09,
        top: size * 0.09 + paddingTop,
        bottom: size * 0.09,
      ),
      decoration: BoxDecoration(color: AppColors.accentPink),
      child: Center(
        child: SvgPicture.asset(
          'assets/svgs/logo.svg',
          colorFilter: ColorFilter.mode(
            AppColors.textPrimaryLight,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
