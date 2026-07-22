import 'package:flutter/foundation.dart';

/// Pure UI state for the Login Screen.
/// Contains no domain or authentication logic.
@immutable
class LoginState {
  final bool isPasswordVisible;
  final bool rememberMe;

  const LoginState({
    this.isPasswordVisible = false,
    this.rememberMe = false,
  });

  LoginState copyWith({
    bool? isPasswordVisible,
    bool? rememberMe,
  }) {
    return LoginState(
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      rememberMe: rememberMe ?? this.rememberMe,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LoginState &&
          runtimeType == other.runtimeType &&
          isPasswordVisible == other.isPasswordVisible &&
          rememberMe == other.rememberMe;

  @override
  int get hashCode => isPasswordVisible.hashCode ^ rememberMe.hashCode;
}
