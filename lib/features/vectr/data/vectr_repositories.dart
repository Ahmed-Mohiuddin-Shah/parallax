import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path_provider/path_provider.dart';
import 'package:parallax/features/vectr/data/vectr_api_client.dart';
import 'package:parallax/features/vectr/data/vectr_models.dart';
import 'package:parallax/routes/api_routes.dart';

class AuthRepository {
  AuthRepository(this._client, {FlutterSecureStorage? secureStorage})
    : _secureStorage = secureStorage ?? const FlutterSecureStorage();

  static const _accessTokenKey = 'vectr_access_token';

  final VectrApiClient _client;
  final FlutterSecureStorage _secureStorage;

  Future<String?> restoreToken() async {
    final token = await _secureStorage.read(key: _accessTokenKey);
    _client.accessToken = token;
    return token;
  }

  Future<VectrUser> register({
    required String email,
    required String password,
  }) async {
    final json = await _client.postJson(
      ApiRoutes.authRegister,
      authenticated: false,
      body: {'email': email, 'password': password},
    );
    return VectrUser.fromJson(json! as Map<String, dynamic>);
  }

  Future<AuthToken> login({
    required String email,
    required String password,
  }) async {
    final json = await _client.postForm(
      ApiRoutes.authLogin,
      fields: {'username': email, 'password': password},
    );
    final token = AuthToken.fromJson(json! as Map<String, dynamic>);
    _client.accessToken = token.accessToken;
    await _secureStorage.write(key: _accessTokenKey, value: token.accessToken);
    return token;
  }

  Future<void> logout() async {
    _client.accessToken = null;
    await _secureStorage.delete(key: _accessTokenKey);
  }
}

class CarsRepository {
  const CarsRepository(this._client);

  final VectrApiClient _client;

  Future<List<VectrCar>> listCars() async {
    final json = await _client.getJson(ApiRoutes.vectrCars);
    return (json! as List<dynamic>)
        .map((item) => VectrCar.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<VectrCar> createCar(CarPayload payload) async {
    final json = await _client.postJson(
      ApiRoutes.vectrCars,
      expectedStatuses: const {201},
      body: payload.toJson(),
    );
    return VectrCar.fromJson(json! as Map<String, dynamic>);
  }

  Future<VectrCar> getCar(String carId) async {
    final json = await _client.getJson('${ApiRoutes.vectrCars}/$carId');
    return VectrCar.fromJson(json! as Map<String, dynamic>);
  }

  Future<VectrCar> updateCar(String carId, Map<String, dynamic> fields) async {
    final json = await _client.patchJson(
      '${ApiRoutes.vectrCars}/$carId',
      body: fields,
    );
    return VectrCar.fromJson(json! as Map<String, dynamic>);
  }

  Future<void> deleteCar(String carId) {
    return _client.delete('${ApiRoutes.vectrCars}/$carId');
  }

  Future<String> uploadCover({
    required String carId,
    required Uint8List bytes,
    required String filename,
  }) async {
    final json = await _client.uploadFile(
      '${ApiRoutes.vectrCars}/$carId/cover',
      bytes: bytes,
      filename: filename,
    );
    return (json! as Map<String, dynamic>)['cover_object_id'] as String;
  }

  Future<String> downloadCover(String carId) async {
    final downloaded = await _client.download(
      '${ApiRoutes.vectrCars}/$carId/cover/download',
    );
    return _saveDownloadedFile(
      bytes: downloaded.bytes,
      preferredName: 'vectr-car-$carId-cover',
      headers: downloaded.headers,
    );
  }
}

class ExpensesRepository {
  const ExpensesRepository(this._client);

  final VectrApiClient _client;

  Future<List<VectrExpense>> listExpenses([
    ExpenseFilters filters = const ExpenseFilters(),
  ]) async {
    final json = await _client.getJson(
      ApiRoutes.vectrExpenses,
      queryParameters: filters.toQueryParameters(),
    );
    return (json! as List<dynamic>)
        .map((item) => VectrExpense.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<VectrExpense> createExpense(ExpensePayload payload) async {
    final json = await _client.postJson(
      ApiRoutes.vectrExpenses,
      expectedStatuses: const {201},
      body: payload.toJson(),
    );
    return VectrExpense.fromJson(json! as Map<String, dynamic>);
  }

  Future<VectrExpense> getExpense(String expenseId) async {
    final json = await _client.getJson('${ApiRoutes.vectrExpenses}/$expenseId');
    return VectrExpense.fromJson(json! as Map<String, dynamic>);
  }

  Future<VectrExpense> updateExpense(
    String expenseId,
    Map<String, dynamic> fields,
  ) async {
    final json = await _client.patchJson(
      '${ApiRoutes.vectrExpenses}/$expenseId',
      body: fields,
    );
    return VectrExpense.fromJson(json! as Map<String, dynamic>);
  }

  Future<void> deleteExpense(String expenseId) {
    return _client.delete('${ApiRoutes.vectrExpenses}/$expenseId');
  }

  Future<VectrAttachment> uploadAttachment({
    required String expenseId,
    required Uint8List bytes,
    required String filename,
  }) async {
    final json = await _client.uploadFile(
      '${ApiRoutes.vectrExpenses}/$expenseId/attachments',
      bytes: bytes,
      filename: filename,
    );
    return VectrAttachment.fromJson(json! as Map<String, dynamic>);
  }

  Future<String> downloadAttachment(VectrAttachment attachment) async {
    final downloaded = await _client.download(
      '${ApiRoutes.vectrAttachments}/${attachment.id}/download',
    );
    return _saveDownloadedFile(
      bytes: downloaded.bytes,
      preferredName: attachment.filename ?? 'vectr-attachment-${attachment.id}',
      headers: downloaded.headers,
    );
  }
}

class AnalyticsRepository {
  const AnalyticsRepository(this._client);

  final VectrApiClient _client;

  Future<List<TotalPerCar>> totalsPerCar() async {
    final json = await _client.getJson(ApiRoutes.vectrAnalyticsTotalsPerCar);
    return (json! as List<dynamic>)
        .map((item) => TotalPerCar.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<MonthlySpending>> monthlySpending({String? carId}) async {
    final json = await _client.getJson(
      ApiRoutes.vectrAnalyticsMonthlySpending,
      queryParameters: _carQuery(carId),
    );
    return (json! as List<dynamic>)
        .map((item) => MonthlySpending.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<CategoryBreakdown>> categoryBreakdown({String? carId}) async {
    final json = await _client.getJson(
      ApiRoutes.vectrAnalyticsCategoryBreakdown,
      queryParameters: _carQuery(carId),
    );
    return (json! as List<dynamic>)
        .map((item) => CategoryBreakdown.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<PaidUnpaidTotals> paidUnpaid({String? carId}) async {
    final json = await _client.getJson(
      ApiRoutes.vectrAnalyticsPaidUnpaid,
      queryParameters: _carQuery(carId),
    );
    return PaidUnpaidTotals.fromJson(json! as Map<String, dynamic>);
  }

  Future<List<CostPerKm>> costPerKm() async {
    final json = await _client.getJson(ApiRoutes.vectrAnalyticsCostPerKm);
    return (json! as List<dynamic>)
        .map((item) => CostPerKm.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<AnalyticsSnapshot> snapshot({String? carId}) async {
    final totals = await totalsPerCar();
    final monthly = await monthlySpending(carId: carId);
    final categories = await categoryBreakdown(carId: carId);
    final paid = await paidUnpaid(carId: carId);
    final cost = await costPerKm();
    return AnalyticsSnapshot(
      totalsPerCar: totals,
      monthlySpending: monthly,
      categoryBreakdown: categories,
      paidUnpaidTotals: paid,
      costPerKm: cost,
    );
  }
}

Map<String, String>? _carQuery(String? carId) {
  if (carId == null) return null;
  return {'car_id': carId};
}

Future<String> _saveDownloadedFile({
  required Uint8List bytes,
  required String preferredName,
  required Map<String, String> headers,
}) async {
  final directory = await getApplicationDocumentsDirectory();
  final filename =
      _filenameFromHeaders(headers) ?? _safeFilename(preferredName);
  final file = File('${directory.path}/$filename');
  await file.writeAsBytes(bytes, flush: true);
  return file.path;
}

String? _filenameFromHeaders(Map<String, String> headers) {
  final disposition = headers['content-disposition'];
  if (disposition == null) return null;

  final match = RegExp('filename="?([^";]+)"?').firstMatch(disposition);
  final filename = match?.group(1);
  if (filename == null || filename.isEmpty) return null;
  return _safeFilename(filename);
}

String _safeFilename(String filename) {
  return filename.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');
}
