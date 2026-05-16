import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:parallax/configs/env_config.dart';
import 'package:parallax/core/api/parallax_api_exception.dart';

class DownloadedParallaxFile {
  const DownloadedParallaxFile({required this.bytes, required this.headers});

  final Uint8List bytes;
  final Map<String, String> headers;
}

typedef UnauthorizedCallback = void Function();

class ParallaxApiClient {
  ParallaxApiClient({http.Client? httpClient})
    : _httpClient = httpClient ?? http.Client();

  final http.Client _httpClient;
  String? accessToken;
  UnauthorizedCallback? onUnauthorized;

  Future<Object?> getJson(
    String path, {
    Map<String, String>? queryParameters,
    bool authenticated = true,
  }) async {
    final response = await _httpClient.get(
      _uri(path, queryParameters),
      headers: _headers(authenticated: authenticated),
    );
    return _handleResponse(response, expectedStatuses: const {200});
  }

  Future<Object?> postJson(
    String path, {
    Map<String, dynamic>? body,
    bool authenticated = true,
    Set<int> expectedStatuses = const {200},
  }) async {
    final response = await _httpClient.post(
      _uri(path),
      headers: _headers(authenticated: authenticated),
      body: jsonEncode(body ?? const <String, dynamic>{}),
    );
    return _handleResponse(response, expectedStatuses: expectedStatuses);
  }

  Future<Object?> postForm(
    String path, {
    required Map<String, String> fields,
    bool authenticated = false,
    Set<int> expectedStatuses = const {200},
  }) async {
    final response = await _httpClient.post(
      _uri(path),
      headers: _headers(
        authenticated: authenticated,
        contentType: 'application/x-www-form-urlencoded',
      ),
      body: fields,
    );
    return _handleResponse(response, expectedStatuses: expectedStatuses);
  }

  Future<Object?> patchJson(
    String path, {
    required Map<String, dynamic> body,
    Set<int> expectedStatuses = const {200},
  }) async {
    final response = await _httpClient.patch(
      _uri(path),
      headers: _headers(),
      body: jsonEncode(body),
    );
    return _handleResponse(response, expectedStatuses: expectedStatuses);
  }

  Future<void> delete(String path) async {
    final response = await _httpClient.delete(_uri(path), headers: _headers());
    _handleResponse(response, expectedStatuses: const {204});
  }

  Future<Object?> uploadFile(
    String path, {
    required Uint8List bytes,
    required String filename,
    Map<String, String> fields = const {},
  }) async {
    final request = http.MultipartRequest('POST', _uri(path));
    request.headers.addAll(_headers(contentType: null));
    for (final entry in fields.entries) {
      request.fields[entry.key] = entry.value;
    }
    request.files.add(
      http.MultipartFile.fromBytes('file', bytes, filename: filename),
    );

    final streamedResponse = await _httpClient.send(request);
    final response = await http.Response.fromStream(streamedResponse);
    return _handleResponse(response, expectedStatuses: const {200});
  }

  Future<DownloadedParallaxFile> download(String path, {String? range}) async {
    final request = http.Request('GET', _uri(path));
    request.headers.addAll(_headers(contentType: null));
    if (range != null) {
      request.headers['Range'] = range;
    }

    final response = await _httpClient.send(request);
    final bytes = await response.stream.toBytes();
    if (response.statusCode != 200 && response.statusCode != 206) {
      _throwResponseError(response.statusCode, utf8.decode(bytes));
    }

    return DownloadedParallaxFile(
      bytes: Uint8List.fromList(bytes),
      headers: response.headers,
    );
  }

  Uri _uri(String path, [Map<String, String>? queryParameters]) {
    final base = Uri.parse(EnvConfig.apiBaseUrl);
    final pathSegments = [
      ...base.pathSegments.where((segment) => segment.isNotEmpty),
      ...path.split('/').where((segment) => segment.isNotEmpty),
    ];
    return base.replace(
      pathSegments: pathSegments,
      queryParameters: queryParameters?.isEmpty == true
          ? null
          : queryParameters,
    );
  }

  Map<String, String> _headers({
    bool authenticated = true,
    String? contentType = 'application/json',
  }) {
    final headers = <String, String>{};
    if (contentType != null) headers['Content-Type'] = contentType;
    if (authenticated && accessToken != null) {
      headers['Authorization'] = 'Bearer $accessToken';
    }
    return headers;
  }

  Object? _handleResponse(
    http.Response response, {
    required Set<int> expectedStatuses,
  }) {
    if (expectedStatuses.contains(response.statusCode)) {
      if (response.body.isEmpty) return null;
      return jsonDecode(response.body);
    }
    _throwResponseError(response.statusCode, response.body);
  }

  Never _throwResponseError(int statusCode, String body) {
    if (statusCode == 401) {
      onUnauthorized?.call();
    }

    Object? details;
    var message = 'Request failed';

    if (body.isNotEmpty) {
      try {
        details = jsonDecode(body);
        if (details is Map<String, dynamic>) {
          final detail = details['detail'];
          message = detail is String ? detail : jsonEncode(detail);
        } else {
          message = details.toString();
        }
      } catch (_) {
        message = body;
      }
    }

    throw ParallaxApiException(
      statusCode: statusCode,
      message: message,
      details: details,
    );
  }
}
