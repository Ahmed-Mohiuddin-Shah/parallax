import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:parallax/core/api/parallax_api_client.dart';
import 'package:parallax/core/auth/auth_models.dart';
import 'package:parallax/routes/api_routes.dart';

abstract class SecureKeyValueStore {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
}

class FlutterSecureKeyValueStore implements SecureKeyValueStore {
  FlutterSecureKeyValueStore([FlutterSecureStorage? storage])
    : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);
}

class AuthRepository {
  AuthRepository(this._client, {SecureKeyValueStore? secureStorage})
    : _secureStorage = secureStorage ?? FlutterSecureKeyValueStore();

  static const _accessTokenKey = 'parallax_access_token';
  static const _prismContextKey = 'parallax_prism_context';
  static const _userEmailKey = 'parallax_user_email';
  static const _userIdKey = 'parallax_user_id';
  static const _legacyAccessTokenKey = 'vectr_access_token';

  final ParallaxApiClient _client;
  final SecureKeyValueStore _secureStorage;

  AuthSession _session = const AuthSession();
  void Function()? onSessionCleared;

  AuthSession get session => _session;

  Future<AuthSession?> restoreSession() async {
    await _migrateLegacyToken();

    final token = await _secureStorage.read(_accessTokenKey);
    final email = await _secureStorage.read(_userEmailKey);
    final userId = await _secureStorage.read(_userIdKey);
    final prismJson = await _secureStorage.read(_prismContextKey);

    PrismContext? prismContext;
    if (prismJson != null && prismJson.isNotEmpty) {
      prismContext = PrismContext.fromJsonString(prismJson);
    }

    _client.accessToken = token;
    _session = AuthSession(
      accessToken: token,
      email: email,
      userId: userId,
      prismContext: prismContext,
    );

    if (token == null || token.isEmpty) {
      return null;
    }

    if (prismContext == null) {
      try {
        await refreshPrism();
      } catch (_) {
        // Session may still work for Parallax API routes without prism.
      }
    }

    return _session;
  }

  Future<void> _migrateLegacyToken() async {
    final legacy = await _secureStorage.read(_legacyAccessTokenKey);
    if (legacy == null || legacy.isEmpty) return;

    await _secureStorage.write(_accessTokenKey, legacy);
    await _secureStorage.delete(_legacyAccessTokenKey);
  }

  Future<RegisterResponse> register({
    required String email,
    required String password,
  }) async {
    final json = await _client.postJson(
      ApiRoutes.authRegister,
      authenticated: false,
      expectedStatuses: const {201},
      body: {'email': email, 'password': password},
    );
    final response = RegisterResponse.fromJson(json! as Map<String, dynamic>);
    await _persistPrismContext(response.prismContext);
    _session = _session.copyWith(
      email: response.user.email,
      userId: response.user.id,
      prismContext: response.prismContext,
    );
    return response;
  }

  Future<AuthSession> login({
    required String email,
    required String password,
  }) async {
    final json = await _client.postForm(
      ApiRoutes.authLogin,
      fields: {'username': email, 'password': password},
    );
    final response = LoginResponse.fromJson(json! as Map<String, dynamic>);
    await _persistSession(
      accessToken: response.accessToken,
      email: email,
      prismContext: response.prismContext,
      userId: _session.userId,
    );
    return _session;
  }

  Future<PrismContext> refreshPrism() async {
    final json = await _client.postJson(ApiRoutes.authPrismRefresh);
    final map = json! as Map<String, dynamic>;
    final prismJson = map['prism_context'] as Map<String, dynamic>? ?? map;
    final prismContext = PrismContext.fromJson(prismJson);
    await _persistPrismContext(prismContext);
    _session = _session.copyWith(prismContext: prismContext);
    return prismContext;
  }

  Future<void> updatePrismContext(PrismContext prismContext) async {
    await _persistPrismContext(prismContext);
    _session = _session.copyWith(prismContext: prismContext);
  }

  Future<void> logout() async {
    await clearSession(notify: false);
  }

  Future<void> clearSession({required bool notify}) async {
    _client.accessToken = null;
    _session = const AuthSession();
    await _secureStorage.delete(_accessTokenKey);
    await _secureStorage.delete(_prismContextKey);
    await _secureStorage.delete(_userEmailKey);
    await _secureStorage.delete(_userIdKey);
    if (notify) {
      onSessionCleared?.call();
    }
  }

  Future<void> _persistSession({
    required String accessToken,
    required String email,
    required PrismContext prismContext,
    String? userId,
  }) async {
    _client.accessToken = accessToken;
    _session = AuthSession(
      accessToken: accessToken,
      email: email,
      userId: userId ?? _session.userId,
      prismContext: prismContext,
    );
    await _secureStorage.write(_accessTokenKey, accessToken);
    await _secureStorage.write(_userEmailKey, email);
    if (userId != null) {
      await _secureStorage.write(_userIdKey, userId);
    }
    await _persistPrismContext(prismContext);
  }

  Future<void> _persistPrismContext(PrismContext prismContext) async {
    await _secureStorage.write(_prismContextKey, prismContext.toJsonString());
  }
}
