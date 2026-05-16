import 'dart:convert';

class ParallaxUser {
  const ParallaxUser({
    required this.id,
    required this.email,
    required this.isAdmin,
  });

  final String id;
  final String email;
  final bool isAdmin;

  factory ParallaxUser.fromJson(Map<String, dynamic> json) {
    return ParallaxUser(
      id: json['id'] as String,
      email: json['email'] as String,
      isAdmin: json['is_admin'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'email': email, 'is_admin': isAdmin};
  }
}

class PrismAccess {
  const PrismAccess({
    required this.prismId,
    required this.prismToken,
    required this.tokenExpiresAt,
  });

  final String prismId;
  final String prismToken;
  final DateTime tokenExpiresAt;

  factory PrismAccess.fromJson(Map<String, dynamic> json) {
    return PrismAccess(
      prismId: json['prism_id'] as String,
      prismToken: json['prism_token'] as String,
      tokenExpiresAt: DateTime.parse(json['token_expires_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'prism_id': prismId,
      'prism_token': prismToken,
      'token_expires_at': tokenExpiresAt.toUtc().toIso8601String(),
    };
  }

  bool get isExpired => DateTime.now().toUtc().isAfter(tokenExpiresAt);
}

class PrismContext {
  const PrismContext({required this.prism, required this.publicPrism});

  final PrismAccess prism;
  final PrismAccess publicPrism;

  factory PrismContext.fromJson(Map<String, dynamic> json) {
    return PrismContext(
      prism: PrismAccess.fromJson(json['prism'] as Map<String, dynamic>),
      publicPrism: PrismAccess.fromJson(
        json['public_prism'] as Map<String, dynamic>,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {'prism': prism.toJson(), 'public_prism': publicPrism.toJson()};
  }

  String toJsonString() => jsonEncode(toJson());

  static PrismContext fromJsonString(String value) {
    return PrismContext.fromJson(jsonDecode(value) as Map<String, dynamic>);
  }
}

class RegisterResponse {
  const RegisterResponse({required this.user, required this.prismContext});

  final ParallaxUser user;
  final PrismContext prismContext;

  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    return RegisterResponse(
      user: ParallaxUser.fromJson(json['user'] as Map<String, dynamic>),
      prismContext: PrismContext.fromJson(
        json['prism_context'] as Map<String, dynamic>,
      ),
    );
  }
}

class LoginResponse {
  const LoginResponse({
    required this.accessToken,
    required this.tokenType,
    required this.prismContext,
  });

  final String accessToken;
  final String tokenType;
  final PrismContext prismContext;

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      accessToken: json['access_token'] as String,
      tokenType: json['token_type'] as String? ?? 'bearer',
      prismContext: PrismContext.fromJson(
        json['prism_context'] as Map<String, dynamic>,
      ),
    );
  }
}

class AuthSession {
  const AuthSession({
    this.accessToken,
    this.email,
    this.userId,
    this.prismContext,
  });

  final String? accessToken;
  final String? email;
  final String? userId;
  final PrismContext? prismContext;

  bool get isAuthenticated => accessToken != null && accessToken!.isNotEmpty;

  AuthSession copyWith({
    String? accessToken,
    String? email,
    String? userId,
    PrismContext? prismContext,
  }) {
    return AuthSession(
      accessToken: accessToken ?? this.accessToken,
      email: email ?? this.email,
      userId: userId ?? this.userId,
      prismContext: prismContext ?? this.prismContext,
    );
  }
}

class CoverUploadResult {
  const CoverUploadResult({required this.coverObjectId, this.prismContext});

  final String coverObjectId;
  final PrismContext? prismContext;

  factory CoverUploadResult.fromJson(Map<String, dynamic> json) {
    return CoverUploadResult(
      coverObjectId: json['cover_object_id'] as String,
      prismContext: json['prism_context'] == null
          ? null
          : PrismContext.fromJson(
              json['prism_context'] as Map<String, dynamic>,
            ),
    );
  }
}

class AttachmentUploadResult {
  const AttachmentUploadResult({
    required this.attachmentJson,
    this.prismContext,
  });

  final Map<String, dynamic> attachmentJson;
  final PrismContext? prismContext;

  factory AttachmentUploadResult.fromJson(Map<String, dynamic> json) {
    final attachmentJson = Map<String, dynamic>.from(json);
    attachmentJson.remove('prism_context');
    return AttachmentUploadResult(
      attachmentJson: attachmentJson,
      prismContext: json['prism_context'] == null
          ? null
          : PrismContext.fromJson(
              json['prism_context'] as Map<String, dynamic>,
            ),
    );
  }
}
