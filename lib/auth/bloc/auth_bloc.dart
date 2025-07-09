import 'package:flutter_bloc/flutter_bloc.dart';
import '../repository/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthBloc extends Bloc<AuthEvent, AuthenticationState> {
  final AuthRepository _authRepository;

  AuthBloc({required AuthRepository authRepository})
      : _authRepository = authRepository,
        super(AuthenticationState.initial()) {
    on<AuthCheckRequested>(_onAuthCheckRequested);
    on<AuthSignInRequested>(_onAuthSignInRequested);
    on<AuthSignUpRequested>(_onAuthSignUpRequested);
    on<AuthSignOutRequested>(_onAuthSignOutRequested);
    on<AuthSignInWithGoogleRequested>(_onAuthSignInWithGoogleRequested);
  }

  Future<void> _onAuthCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthenticationState.loading());
    try {
      final isAuthenticated = _authRepository.isAuthenticated();
      if (isAuthenticated) {
        final user = _authRepository.getCurrentUser();
        emit(AuthenticationState.authenticated(user!));
      } else {
        emit(AuthenticationState.unauthenticated());
      }
    } catch (e) {
      emit(AuthenticationState.error('Bir hata oluştu'));
    }
  }

  Future<void> _onAuthSignInRequested(
    AuthSignInRequested event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthenticationState.loading());
    try {
      final user = await _authRepository.signIn(
        email: event.email,
        password: event.password,
      );
      if (user != null) {
        emit(AuthenticationState.authenticated(user));
      } else {
        emit(AuthenticationState.error('Giriş işlemi başarısız'));
      }
    } catch (e) {
      print('SignIn error: ' + e.toString());
      String errorMessage = 'Bir hata oluştu';
      if (e is FirebaseAuthException) {
        if (e.code == 'user-not-found') {
          errorMessage = 'Kullanıcı bulunamadı';
        } else if (e.code == 'wrong-password') {
          errorMessage = 'Geçersiz e-posta veya şifre';
        } else if (e.code == 'invalid-email') {
          errorMessage = 'Geçersiz e-posta adresi';
        }
      }
      emit(AuthenticationState.error(errorMessage));
    }
  }

  Future<void> _onAuthSignUpRequested(
    AuthSignUpRequested event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthenticationState.loading());
    try {
      final user = await _authRepository.signUp(
        email: event.email,
        password: event.password,
      );
      if (user != null) {
        emit(AuthenticationState.authenticated(user));
      } else {
        emit(AuthenticationState.error('Kayıt işlemi başarısız'));
      }
    } catch (e) {
      print('SignUp error: ' + e.toString());
      String errorMessage = 'Bir hata oluştu';
      if (e is FirebaseAuthException) {
        if (e.code == 'email-already-in-use') {
          errorMessage = 'Bu e-posta adresi zaten kullanılıyor';
        } else if (e.code == 'weak-password') {
          errorMessage = 'Şifre en az 6 karakter olmalıdır';
        } else if (e.code == 'invalid-email') {
          errorMessage = 'Geçerli bir e-posta adresi girin';
        }
      }
      emit(AuthenticationState.error(errorMessage));
    }
  }

  Future<void> _onAuthSignOutRequested(
    AuthSignOutRequested event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthenticationState.loading());
    try {
      await _authRepository.signOut();
      emit(AuthenticationState.unauthenticated());
    } catch (e) {
      emit(AuthenticationState.error('Çıkış yapılırken bir hata oluştu'));
    }
  }

  Future<void> _onAuthSignInWithGoogleRequested(
    AuthSignInWithGoogleRequested event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthenticationState.loading());
    try {
      final user = await _authRepository.signInWithGoogle();
      if (user != null) {
        emit(AuthenticationState.authenticated(user));
      } else {
        emit(AuthenticationState.error('Google ile giriş iptal edildi'));
      }
    } catch (e) {
      print('Google SignIn error: ' + e.toString());
      emit(AuthenticationState.error('Google ile giriş başarısız: ${e.toString()}'));
    }
  }
}
