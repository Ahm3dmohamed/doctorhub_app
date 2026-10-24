import 'package:doctorhub_app/core/di/injection_container.dart';
import 'package:doctorhub_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/register_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Cubit responsible for managing registration interactions and Supabase sign-up.
class RegisterCubit extends Cubit<RegisterState> {
  final AuthRepository _authRepository;

  RegisterCubit({AuthRepository? authRepository})
    : _authRepository = authRepository ?? sl<AuthRepository>(),
      super(const RegisterState());

  /// Toggles password text visibility.
  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));
  }

  /// Register a new account with email, password, and phone number.
  /// Does not pass client-side privileged roles to prevent privilege escalation.
  Future<void> register({
    required String email,
    required String password,
    required String phone,
    String? fullName,
  }) async {
    if (state.isLoading) return; // Prevent duplicate submissions

    emit(state.copyWith(status: RegisterStatus.loading, errorMessage: null));

    try {
      final user = await _authRepository.register(
        email: email.trim(),
        password: password,
        phone: phone.trim(),
        fullName: fullName,
      );

      // Detect if Supabase project requires email confirmation before login
      if (!user.isEmailConfirmed && _authRepository.currentSession == null) {
        emit(
          state.copyWith(
            status: RegisterStatus.confirmationEmailSent,
            user: user,
          ),
        );
      } else {
        emit(state.copyWith(status: RegisterStatus.success, user: user));
      }
    } on AuthException catch (e) {
      emit(
        state.copyWith(status: RegisterStatus.failure, errorMessage: e.message),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: RegisterStatus.failure,
          errorMessage:
              'Registration failed. Please check your network and try again.',
        ),
      );
    }
  }

  /// Reset status back to initial
  void resetStatus() {
    emit(state.copyWith(status: RegisterStatus.initial, errorMessage: null));
  }
}
