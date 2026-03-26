import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';
import 'package:parallax/configs/utils/utils.dart';

class ParallaxWindowControlsWidget extends StatelessWidget {
  const ParallaxWindowControlsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final Size size = XUtils.getDimensions(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Padding(
          padding: EdgeInsets.all(size.width * 0.003),
          child: Icon(
            Icons.call_received_sharp,
            color: AppColors.quickPlayFadedCenter,
            size: size.width * 0.01,
          ),
        ),
        Padding(
          padding: EdgeInsets.all(size.width * 0.003),
          child: Icon(
            Icons.minimize,
            color: AppColors.quickPlayFadedCenter,
            size: size.width * 0.01,
          ),
        ),
        Padding(
          padding: EdgeInsets.all(size.width * 0.003),
          child: Icon(
            Icons.crop_square,
            color: AppColors.quickPlayFadedCenter,
            size: size.width * 0.01,
          ),
        ),
        Padding(
          padding: EdgeInsets.all(size.width * 0.003),
          child: Icon(
            Icons.close,
            color: AppColors.quickPlayFadedCenter,
            size: size.width * 0.01,
          ),
        ),
      ],
    );
  }
}
