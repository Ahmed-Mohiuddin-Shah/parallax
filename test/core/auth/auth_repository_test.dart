import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:parallax/core/api/parallax_api_client.dart';
import 'package:parallax/core/auth/auth_repository.dart';
class _MemoryStore implements SecureKeyValueStore {
  final Map<String, String> _values = {};

  @override
  Future<void> delete(String key) async => _values.remove(key);

  @override
  Future<String?> read(String key) async => _values[key];

  @override
  Future<void> write(String key, String value) async => _values[key] = value;
}

void main() {
  setUpAll(() {
    dotenv.loadFromString(
      envString: 'FLAVOR=TEST\nTEST_API_URL=https://example.test\n',
    );
  });

  test('register expects 201 and stores prism context before login', () async {
    final storage = _MemoryStore();
    final client = ParallaxApiClient(
      httpClient: MockClient((request) async {
        if (request.url.path.endsWith('/register')) {
          return http.Response(
            jsonEncode({
              'user': {
                'id': 'user-id',
                'email': 'driver@example.com',
                'is_admin': false,
              },
              'prism_context': _prismContextJson(),
            }),
            201,
          );
        }
        return http.Response('{}', 404);
      }),
    );
    final repository = AuthRepository(client, secureStorage: storage);

    final response = await repository.register(
      email: 'driver@example.com',
      password: 'password123',
    );

    expect(response.user.id, 'user-id');
    expect(await storage.read('parallax_prism_context'), isNotNull);
    expect(await storage.read('parallax_access_token'), isNull);
  });

  test('login persists bearer token and prism context', () async {
    final storage = _MemoryStore();
    final client = ParallaxApiClient(
      httpClient: MockClient((request) async {
        if (request.url.path.endsWith('/login')) {
          return http.Response(
            jsonEncode({
              'access_token': 'jwt-token',
              'token_type': 'bearer',
              'prism_context': _prismContextJson(),
            }),
            200,
          );
        }
        return http.Response('{}', 404);
      }),
    );
    final repository = AuthRepository(client, secureStorage: storage);

    final session = await repository.login(
      email: 'driver@example.com',
      password: 'password123',
    );

    expect(session.accessToken, 'jwt-token');
    expect(client.accessToken, 'jwt-token');
    expect(await storage.read('parallax_access_token'), 'jwt-token');
    expect(await storage.read('parallax_user_email'), 'driver@example.com');
  });

  test('restoreSession migrates legacy vectr token key', () async {
    final storage = _MemoryStore();
    await storage.write('vectr_access_token', 'legacy-token');
    final client = ParallaxApiClient(
      httpClient: MockClient((_) async => http.Response('[]', 200)),
    );
    final repository = AuthRepository(client, secureStorage: storage);

    final session = await repository.restoreSession();

    expect(session?.accessToken, 'legacy-token');
    expect(await storage.read('parallax_access_token'), 'legacy-token');
    expect(await storage.read('vectr_access_token'), isNull);
  });

  test('refreshPrism updates stored prism context', () async {
    final storage = _MemoryStore();
    final client = ParallaxApiClient(
      httpClient: MockClient((request) async {
        if (request.url.path.endsWith('/prism/refresh')) {
          return http.Response(jsonEncode(_prismContextJson()), 200);
        }
        return http.Response('{}', 404);
      }),
    )..accessToken = 'jwt-token';
    final repository = AuthRepository(client, secureStorage: storage);

    final refreshed = await repository.refreshPrism();

    expect(refreshed.prism.prismToken, 'private-token');
    expect(await storage.read('parallax_prism_context'), isNotNull);
  });
}

Map<String, dynamic> _prismContextJson() {
  return {
    'prism': {
      'prism_id': 'private-prism',
      'prism_token': 'private-token',
      'token_expires_at': '2026-05-17T12:00:00Z',
    },
    'public_prism': {
      'prism_id': 'public-prism',
      'prism_token': 'public-token',
      'token_expires_at': '2026-05-23T12:00:00Z',
    },
  };
}
