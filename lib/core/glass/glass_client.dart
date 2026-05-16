import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:parallax/configs/env_config.dart';
import 'package:parallax/core/auth/auth_models.dart';

class GlassClient {
  GlassClient({http.Client? httpClient})
    : _httpClient = httpClient ?? http.Client();

  final http.Client _httpClient;

  Future<Uint8List> downloadObject({
    required String objectId,
    required PrismContext prismContext,
    bool usePublicPrism = false,
  }) async {
    final access = usePublicPrism
        ? prismContext.publicPrism
        : prismContext.prism;
    final baseUrl = EnvConfig.glassBaseUrl;
    if (baseUrl == null || baseUrl.isEmpty) {
      throw StateError('GLASS_BASE_URL is not configured');
    }
    final uri = Uri.parse('$baseUrl/objects/$objectId');
    final response = await _httpClient.get(
      uri,
      headers: {'Authorization': 'Bearer ${access.prismToken}'},
    );
    if (response.statusCode != 200 && response.statusCode != 206) {
      throw StateError(
        'GLASS download failed (${response.statusCode}) for object $objectId',
      );
    }
    return Uint8List.fromList(response.bodyBytes);
  }
}
