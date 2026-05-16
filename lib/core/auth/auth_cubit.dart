import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parallax/core/api/parallax_api_exception.dart';
import 'package:parallax/core/auth/auth_models.dart';
import 'package:parallax/core/auth/auth_repository.dart';

enum AuthStatus {
  initial,
  restoring,
  unauthenticated,
  authenticating,
  authenticated,
  failure,
}

class AuthState {
  const AuthState({
    required this.status,
    this.email,
    this.errorMessage,
    this.session = const AuthSession(),
  });

  const AuthState.initial()
    : this(status: AuthStatus.initial, session: const AuthSession());

  final AuthStatus status;
  final String? email;
  final String? errorMessage;
  final AuthSession session;

  bool get isAuthenticated => status == AuthStatus.authenticated;

  AuthState copyWith({
    AuthStatus? status,
    String? email,
    String? errorMessage,
    AuthSession? session,
  }) {
    return AuthState(
      status: status ?? this.status,
      email: email ?? this.email,
      errorMessage: errorMessage,
      session: session ?? this.session,
    );
  }
}

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._repository) : super(const AuthState.initial()) {
    _repository.onSessionCleared = onUnauthorized;
  }

  final AuthRepository _repository;

  void onUnauthorized() {
    if (isClosed) return;
    emit(
      const AuthState(
        status: AuthStatus.unauthenticated,
        session: AuthSession(),
      ),
    );
  }

  Future<void> restoreSession() async {
    emit(state.copyWith(status: AuthStatus.restoring));
    try {
      final session = await _repository.restoreSession();
      if (session == null || !session.isAuthenticated) {
        emit(
          state.copyWith(
            status: AuthStatus.unauthenticated,
            session: const AuthSession(),
          ),
        );
        return;
      }
      emit(
        AuthState(
          status: AuthStatus.authenticated,
          email: session.email,
          session: session,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          errorMessage: _messageFor(error),
          session: const AuthSession(),
        ),
      );
    }
  }

  Future<void> login({required String email, required String password}) async {
    emit(state.copyWith(status: AuthStatus.authenticating));
    try {
      final session = await _repository.login(email: email, password: password);
      emit(
        AuthState(
          status: AuthStatus.authenticated,
          email: email,
          session: session,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          errorMessage: _messageFor(error),
        ),
      );
    }
  }

  Future<void> register({
    required String email,
    required String password,
  }) async {
    emit(state.copyWith(status: AuthStatus.authenticating));
    try {
      final registerResponse = await _repository.register(
        email: email,
        password: password,
      );
      try {
        final session = await _repository.login(
          email: email,
          password: password,
        );
        emit(
          AuthState(
            status: AuthStatus.authenticated,
            email: email,
            session: session,
          ),
        );
      } catch (loginError) {
        emit(
          AuthState(
            status: AuthStatus.failure,
            email: email,
            errorMessage:
                'Account created, but sign-in failed: ${_messageFor(loginError)}',
            session: _repository.session.copyWith(
              email: registerResponse.user.email,
              userId: registerResponse.user.id,
              prismContext: registerResponse.prismContext,
            ),
          ),
        );
      }
    } catch (error) {
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          errorMessage: _messageFor(error),
        ),
      );
    }
  }

  Future<void> logout() async {
    await _repository.logout();
    emit(
      const AuthState(
        status: AuthStatus.unauthenticated,
        session: AuthSession(),
      ),
    );
  }

  Future<void> refreshPrismIfNeeded() async {
    final prism = state.session.prismContext;
    if (prism == null || !state.isAuthenticated) return;
    if (!prism.prism.isExpired && !prism.publicPrism.isExpired) return;
    try {
      final refreshed = await _repository.refreshPrism();
      emit(
        state.copyWith(
          session: state.session.copyWith(prismContext: refreshed),
        ),
      );
    } catch (_) {
      // Caller may retry or fall back to Parallax-proxied downloads.
    }
  }

  String _messageFor(Object error) {
    if (error is ParallaxApiException) return error.message;
    return error.toString();
  }
}
