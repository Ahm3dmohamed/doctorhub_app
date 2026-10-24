import 'package:doctorhub_app/features/auth/domain/entities/app_user.dart';
import 'package:flutter/foundation.dart';

/// Status for the registration flow.
enum RegisterStatus {
  initial,
  loading,
  success,
  confirmationEmailSent,
  failure,
}

/// State for the Register screen.
/// Preserves pure UI visibility toggles while adding real registration lifecycle tracking.
@immutable
class RegisterState {
  final bool isPasswordVisible;
  final RegisterStatus status;
  final String? errorMessage;
  final AppUser? user;

  const RegisterState({
    this.isPasswordVisible = false,
    this.status = RegisterStatus.initial,
    this.errorMessage,
    this.user,
  });

  bool get isLoading => status == RegisterStatus.loading;
  bool get isSuccess => status == RegisterStatus.success;
  bool get isConfirmationEmailSent =>
      status == RegisterStatus.confirmationEmailSent;
  bool get isFailure => status == RegisterStatus.failure;

  RegisterState copyWith({
    bool? isPasswordVisible,
    RegisterStatus? status,
    String? errorMessage,
    AppUser? user,
  }) {
    return RegisterState(
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      status: status ?? this.status,
      errorMessage: errorMessage,
      user: user ?? this.user,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RegisterState &&
          runtimeType == other.runtimeType &&
          isPasswordVisible == other.isPasswordVisible &&
          status == other.status &&
          errorMessage == other.errorMessage &&
          user == other.user;

  @override
  int get hashCode =>
      isPasswordVisible.hashCode ^
      status.hashCode ^
      (errorMessage?.hashCode ?? 0) ^
      (user?.hashCode ?? 0);
}
