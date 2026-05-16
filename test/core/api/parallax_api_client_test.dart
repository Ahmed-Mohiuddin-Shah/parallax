import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:parallax/core/api/parallax_api_client.dart';
import 'package:parallax/core/api/parallax_api_exception.dart';
import 'package:parallax/routes/api_routes.dart';

void main() {
  setUpAll(() {
    dotenv.loadFromString(
      envString: 'FLAVOR=TEST\nTEST_API_URL=https://example.test\n',
    );
  });

  test('maps API detail errors into ParallaxApiException', () async {
    final client = ParallaxApiClient(
      httpClient: MockClient(
        (_) async => http.Response('{"detail":"Nope"}', 404),
      ),
    );

    await expectLater(
      client.getJson(ApiRoutes.vectrCars),
      throwsA(
        isA<ParallaxApiException>()
            .having((error) => error.statusCode, 'statusCode', 404)
            .having((error) => error.message, 'message', 'Nope'),
      ),
    );
  });

  test('adds bearer token to authenticated requests', () async {
    final client = ParallaxApiClient(
      httpClient: MockClient((request) async {
        expect(request.headers['Authorization'], 'Bearer token-123');
        expect(request.url.toString(), 'https://example.test/api/vectr/cars');
        return http.Response('[]', 200);
      }),
    )..accessToken = 'token-123';

    final response = await client.getJson(ApiRoutes.vectrCars);

    expect(response, isEmpty);
  });

  test('invokes unauthorized callback on 401', () async {
    var called = false;
    final client = ParallaxApiClient(
      httpClient: MockClient(
        (_) async => http.Response('{"detail":"Unauthorized"}', 401),
      ),
    )..onUnauthorized = () => called = true;

    await expectLater(
      client.getJson(ApiRoutes.vectrCars),
      throwsA(isA<ParallaxApiException>()),
    );

    expect(called, isTrue);
  });
}
