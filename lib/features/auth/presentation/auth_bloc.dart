import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_shortener_client/core/network/api_result.dart';
import 'package:url_shortener_client/features/auth/domain/auth_repository.dart';

enum AuthStatus { checking, unauthenticated, submitting, authenticated }

class AuthState {
  const AuthState({this.status = AuthStatus.checking, this.errorMessage});

  final AuthStatus status;
  final String? errorMessage;

  AuthState copyWith({AuthStatus? status, String? errorMessage}) {
    return AuthState(status: status ?? this.status, errorMessage: errorMessage);
  }
}

sealed class AuthEvent {
  const AuthEvent();
}

class AuthSessionRequested extends AuthEvent {
  const AuthSessionRequested();
}

class AuthLoginRequested extends AuthEvent {
  const AuthLoginRequested({required this.email, required this.password});

  final String email;
  final String password;
}

class AuthSignupRequested extends AuthEvent {
  const AuthSignupRequested({
    required this.name,
    required this.email,
    required this.password,
    required this.confirmPassword,
  });

  final String name;
  final String email;
  final String password;
  final String confirmPassword;
}

class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({required this.repository}) : super(const AuthState()) {
    on<AuthSessionRequested>(_onSessionRequested);
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthSignupRequested>(_onSignupRequested);
    on<AuthLogoutRequested>(_onLogoutRequested);
  }

  final AuthRepository repository;

  Future<void> _onSessionRequested(
    AuthSessionRequested event,
    Emitter<AuthState> emit,
  ) async {
    final result = await repository.restoreSession();
    result.when(
      success: (hasSession) => emit(
        AuthState(
          status: hasSession
              ? AuthStatus.authenticated
              : AuthStatus.unauthenticated,
        ),
      ),
      failure: (error) => emit(
        AuthState(
          status: AuthStatus.unauthenticated,
          errorMessage: error.message,
        ),
      ),
    );
  }

  Future<void> _onLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState(status: AuthStatus.submitting));
    final result = await repository.login(
      email: event.email,
      password: event.password,
    );
    _emitAuthenticationResult(result, emit);
  }

  Future<void> _onSignupRequested(
    AuthSignupRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState(status: AuthStatus.submitting));
    final result = await repository.signup(
      name: event.name,
      email: event.email,
      password: event.password,
      confirmPassword: event.confirmPassword,
    );
    _emitAuthenticationResult(result, emit);
  }

  void _emitAuthenticationResult(
    ApiResult<void> result,
    Emitter<AuthState> emit,
  ) {
    result.when(
      success: (_) => emit(const AuthState(status: AuthStatus.authenticated)),
      failure: (error) => emit(
        AuthState(
          status: AuthStatus.unauthenticated,
          errorMessage: error.message,
        ),
      ),
    );
  }

  Future<void> _onLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    final result = await repository.logout();
    result.when(
      success: (_) => emit(const AuthState(status: AuthStatus.unauthenticated)),
      failure: (error) => emit(
        AuthState(
          status: AuthStatus.authenticated,
          errorMessage: error.message,
        ),
      ),
    );
  }
}
