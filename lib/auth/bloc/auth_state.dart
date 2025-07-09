import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart'; // 👈 добавь этот импорт

enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthenticationState extends Equatable {
  final AuthStatus status;
  final User? user;
  final String? errorMessage;

  const AuthenticationState({
    this.status = AuthStatus.initial,
    this.user,
    this.errorMessage,
  });

  AuthenticationState copyWith({
    AuthStatus? status,
    User? user,
    String? errorMessage,
  }) {
    return AuthenticationState(
      status: status ?? this.status,
      user: user ?? this.user,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, user, errorMessage];

  static AuthenticationState initial() => const AuthenticationState(status: AuthStatus.initial);
  
  static AuthenticationState loading() => const AuthenticationState(status: AuthStatus.loading);
  
  static AuthenticationState authenticated(User user) => AuthenticationState(
    status: AuthStatus.authenticated,
    user: user,
  );
  
  static AuthenticationState unauthenticated() => const AuthenticationState(
    status: AuthStatus.unauthenticated,
  );
  
  static AuthenticationState error(String message) => AuthenticationState(
    status: AuthStatus.error,
    errorMessage: message,
  );
}
