import 'package:doctorhub_app/features/auth/domain/entities/app_user.dart';
import 'package:flutter/foundation.dart';

/// Authentication operation status for Login flow.
enum AuthStatus { initial, loading, success, failure, emailNotConfirmed }

/// State for the Login screen.
/// Combines UI presentation state (visibility, remember me) with authentication lifecycle.
@immutable
class LoginState {
  final bool isPasswordVisible;
  final bool rememberMe;
  final AuthStatus status;
  final String? errorMessage;
  final AppUser? user;

  const LoginState({
    this.isPasswordVisible = false,
    this.rememberMe = false,
    this.status = AuthStatus.initial,
    this.errorMessage,
    this.user,
  });

  bool get isLoading => status == AuthStatus.loading;
  bool get isSuccess => status == AuthStatus.success;
  bool get isFailure => status == AuthStatus.failure;
  bool get isEmailNotConfirmed => status == AuthStatus.emailNotConfirmed;

  LoginState copyWith({
    bool? isPasswordVisible,
    bool? rememberMe,
    AuthStatus? status,
    String? errorMessage,
    AppUser? user,
  }) {
    return LoginState(
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      rememberMe: rememberMe ?? this.rememberMe,
      status: status ?? this.status,
      errorMessage: errorMessage,
      user: user ?? this.user,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LoginState &&
          runtimeType == other.runtimeType &&
          isPasswordVisible == other.isPasswordVisible &&
          rememberMe == other.rememberMe &&
          status == other.status &&
          errorMessage == other.errorMessage &&
          user == other.user;

  @override
  int get hashCode =>
      isPasswordVisible.hashCode ^
      rememberMe.hashCode ^
      status.hashCode ^
      (errorMessage?.hashCode ?? 0) ^
      (user?.hashCode ?? 0);
}
