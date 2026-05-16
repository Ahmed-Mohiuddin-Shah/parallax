class VectrApiException implements Exception {
  const VectrApiException({
    required this.statusCode,
    required this.message,
    this.details,
  });

  final int statusCode;
  final String message;
  final Object? details;

  bool get isUnauthorized => statusCode == 401;

  @override
  String toString() => 'VectrApiException($statusCode): $message';
}
