import 'package:flutter_test/flutter_test.dart';
import 'package:parallax/core/auth/auth_models.dart';

void main() {
  group('auth models', () {
    test('parses register response with nested user and prism_context', () {
      final response = RegisterResponse.fromJson({
        'user': {
          'id': 'user-id',
          'email': 'driver@example.com',
          'is_admin': false,
        },
        'prism_context': _samplePrismContextJson(),
      });

      expect(response.user.email, 'driver@example.com');
      expect(response.prismContext.prism.prismId, 'private-prism');
      expect(response.prismContext.publicPrism.prismToken, 'public-token');
    });

    test('parses login response with bearer and prism_context', () {
      final response = LoginResponse.fromJson({
        'access_token': 'jwt-token',
        'token_type': 'bearer',
        'prism_context': _samplePrismContextJson(),
      });

      expect(response.accessToken, 'jwt-token');
      expect(response.prismContext.prism.prismToken, 'private-token');
    });

    test('serializes prism context for secure storage', () {
      final context = PrismContext.fromJson(_samplePrismContextJson());
      final restored = PrismContext.fromJsonString(context.toJsonString());

      expect(restored.publicPrism.prismId, 'public-prism');
    });
  });
}

Map<String, dynamic> _samplePrismContextJson() {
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
