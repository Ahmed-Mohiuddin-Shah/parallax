import 'package:parallax/configs/constants/colors.dart';
import 'package:flutter/material.dart';

abstract class XUtils {
  static Size getDimensions(BuildContext context) {
    final MediaQueryData? mediaQueryData = MediaQuery.maybeOf(context);
    if (mediaQueryData == null) {
      return const Size(0, 0);
    }
    return mediaQueryData.size;
  }

  static TextDirection getTextDirection(BuildContext context) {
    return Directionality.maybeOf(context) ?? TextDirection.ltr;
  }

  static bool isLTR(BuildContext context) {
    return getTextDirection(context) == TextDirection.ltr;
  }

  static bool isRTL(BuildContext context) {
    return getTextDirection(context) == TextDirection.rtl;
  }

  static EdgeInsets getSafeAreaPadding(BuildContext context) {
    final MediaQueryData? mediaQueryData = MediaQuery.maybeOf(context);
    if (mediaQueryData == null) {
      return const EdgeInsets.all(0);
    }
    return mediaQueryData.padding;
  }

  static void showBanner(BuildContext context, String message, Color color) {
    final ScaffoldMessengerState? scaffoldMessenger = ScaffoldMessenger.maybeOf(
      context,
    );

    if (scaffoldMessenger != null) {
      scaffoldMessenger.showMaterialBanner(
        MaterialBanner(
          content: Text(message),
          backgroundColor: color,
          actions: [
            IconButton(
              onPressed: () {
                scaffoldMessenger.clearMaterialBanners();
              },
              icon: Icon(Icons.close),
            ),
          ],
        ),
      );
      // Automatically dismiss after 3 seconds
      Future.delayed(const Duration(seconds: 3), () {
        scaffoldMessenger.clearMaterialBanners();
      });
    }
  }

  static void showConfirmationDialog(
    BuildContext context,
    String title,
    String message,
    String onCancelText,
    String onConfirmText,
    VoidCallback? onCancel,
    VoidCallback? onConfirm,
  ) {
    showDialog(
      context: context,
      barrierDismissible: true, // Allows tapping outside to dismiss
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28.0), // High rounding
          ),
          elevation: 0,
          backgroundColor: AppColors.base100,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 32.0,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Wraps content tightly
              children: [
                // Title
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22.0,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 12.0),

                // Subtitle
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15.0,
                    fontWeight: FontWeight.w400,
                    color: AppColors.neutral,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 32.0),

                // Buttons Row
                Row(
                  children: [
                    // Cancel / Not Now Button
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          if (onCancel != null) {
                            onCancel();
                          }
                          Navigator.of(context).pop();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.base200,
                          foregroundColor: AppColors.text,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          shape: const StadiumBorder(),
                        ),
                        child: Text(
                          onCancelText,
                          style: TextStyle(
                            fontSize: 15.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 12.0),
                    // Confirm Button
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30.0),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.error.withValues(alpha: 0.4),
                              blurRadius: 16.0,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            if (onConfirm != null) {
                              onConfirm();
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.error,
                            foregroundColor: AppColors.textSecondary,
                            elevation:
                                0, // Handled by Container's BoxShadow for a softer look
                            padding: const EdgeInsets.symmetric(vertical: 16.0),
                            shape: const StadiumBorder(),
                          ),
                          child: Text(
                            onConfirmText,
                            style: TextStyle(
                              fontSize: 15.0,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}