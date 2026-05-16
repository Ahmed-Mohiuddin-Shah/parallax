import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:parallax/features/vectr/data/vectr_api_client.dart';
import 'package:parallax/features/vectr/data/vectr_api_exception.dart';
import 'package:parallax/routes/api_routes.dart';

void main() {
  setUpAll(() {
    dotenv.loadFromString(
      envString: 'FLAVOR=TEST\nTEST_API_URL=https://example.test\n',
    );
  });

  test('maps API detail errors into VectrApiException', () async {
    final client = VectrApiClient(
      httpClient: MockClient(
        (_) async => http.Response('{"detail":"Nope"}', 404),
      ),
    );

    await expectLater(
      client.getJson(ApiRoutes.vectrCars),
      throwsA(
        isA<VectrApiException>()
            .having((error) => error.statusCode, 'statusCode', 404)
            .having((error) => error.message, 'message', 'Nope'),
      ),
    );
  });

  test('adds bearer token to authenticated requests', () async {
    final client = VectrApiClient(
      httpClient: MockClient((request) async {
        expect(request.headers['Authorization'], 'Bearer token-123');
        expect(request.url.toString(), 'https://example.test/api/vectr/cars');
        return http.Response('[]', 200);
      }),
    )..accessToken = 'token-123';

    final response = await client.getJson(ApiRoutes.vectrCars);

    expect(response, isEmpty);
  });
}
