import 'package:flutter/material.dart';
import 'package:parallax/configs/utils/dynamic_text_sizes.dart';

class AppGlobals {
  static late DynamicTextSizes dts;

  AppGlobals._();

  static Future<void> initializeDynamicTextSizes(BuildContext context) async {
    dts = DynamicTextSizes(context);
  }
}
