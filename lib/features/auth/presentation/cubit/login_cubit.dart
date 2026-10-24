import 'package:doctorhub_app/core/di/injection_container.dart';
import 'package:doctorhub_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'login_state.dart';

/// Cubit responsible for managing UI state and Supabase authentication on the Login screen.
class LoginCubit extends Cubit<LoginState> {
  final AuthRepository _authRepository;

  LoginCubit({AuthRepository? authRepository})
    : _authRepository = authRepository ?? sl<AuthRepository>(),
      super(const LoginState());

  /// Toggles password text visibility.
  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));
  }

  /// Toggles remember me checkbox state.
  void toggleRememberMe() {
    emit(state.copyWith(rememberMe: !state.rememberMe));
  }

  /// Sign in with email and password against the existing Supabase project.
  Future<void> login({required String email, required String password}) async {
    if (state.isLoading) return; // Prevent duplicate requests

    emit(state.copyWith(status: AuthStatus.loading, errorMessage: null));

    try {
      final user = await _authRepository.signInWithPassword(
        email: email.trim(),
        password: password,
        rememberMe: state.rememberMe,
      );

      emit(state.copyWith(status: AuthStatus.success, user: user));
    } on AuthException catch (e) {
      final lower = e.message.toLowerCase();
      final isEmailConfirmError =
          lower.contains('verify your email') ||
          lower.contains('email not confirmed');

      emit(
        state.copyWith(
          status: isEmailConfirmError
              ? AuthStatus.emailNotConfirmed
              : AuthStatus.failure,
          errorMessage: e.message,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          errorMessage: 'An unexpected error occurred. Please try again.',
        ),
      );
    }
  }

  /// Reset status back to initial (e.g. after showing an error)
  void resetStatus() {
    emit(state.copyWith(status: AuthStatus.initial, errorMessage: null));
  }
}
