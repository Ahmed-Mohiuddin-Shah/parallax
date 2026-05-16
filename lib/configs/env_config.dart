import 'package:parallax/configs/utils/logger.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class EnvConfig {
  static String get apiBaseUrl {
    final currentFlavor = flavor;
    final url = dotenv.env['${currentFlavor}_API_URL'];
    if (url == null || url.isEmpty) {
      AppLogger.error(
        '${currentFlavor}_API_URL is not set in .env',
        tag: 'EnvConfig',
      );
      throw StateError('${currentFlavor}_API_URL is not set in .env');
    }
    final baseUrl = url.endsWith('/') ? url.substring(0, url.length - 1) : url;
    AppLogger.info('API base URL loaded: $baseUrl', tag: 'EnvConfig');
    return baseUrl;
  }

  static String? get glassBaseUrl {
    final currentFlavor = flavor;
    final url = dotenv.env['${currentFlavor}_GLASS_BASE_URL'];
    if (url == null || url.isEmpty) {
      return null;
    }
    return url.endsWith('/') ? url.substring(0, url.length - 1) : url;
  }

  static String get flavor {
    final flavor = dotenv.env['FLAVOR'];
    if (flavor == null || flavor.isEmpty) {
      AppLogger.error('FLAVOR is not set in .env', tag: 'EnvConfig');
      throw StateError('FLAVOR is not set in .env');
    }
    final upperFlavor = flavor.toUpperCase();
    AppLogger.info('Flavor: $upperFlavor', tag: 'EnvConfig');
    return upperFlavor;
  }

  EnvConfig._();
}
