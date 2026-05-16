class ParallaxApiException implements Exception {
  const ParallaxApiException({
    required this.statusCode,
    required this.message,
    this.details,
  });

  final int statusCode;
  final String message;
  final Object? details;

  bool get isUnauthorized => statusCode == 401;

  @override
  String toString() => 'ParallaxApiException($statusCode): $message';
}
