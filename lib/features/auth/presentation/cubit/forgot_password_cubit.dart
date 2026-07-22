import 'package:doctorhub_app/features/auth/presentation/cubit/forgot_password_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Cubit responsible for UI state management during Forgot Password & Security flow.
/// Strictly UI-only — contains no domain logic, repository, or network calls.
class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit() : super(const ForgotPasswordState());

  /// Updates the current 4-digit OTP PIN code in UI state.
  void updateOtpCode(String code) {
    emit(state.copyWith(otpCode: code));
  }
}
