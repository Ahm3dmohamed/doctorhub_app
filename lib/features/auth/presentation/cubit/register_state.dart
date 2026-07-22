import 'package:flutter/foundation.dart';

/// Pure UI state for the Register Screen.
/// Contains no domain or authentication logic.
@immutable
class RegisterState {
  final bool isPasswordVisible;

  const RegisterState({
    this.isPasswordVisible = false,
  });

  RegisterState copyWith({
    bool? isPasswordVisible,
  }) {
    return RegisterState(
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RegisterState &&
          runtimeType == other.runtimeType &&
          isPasswordVisible == other.isPasswordVisible;

  @override
  int get hashCode => isPasswordVisible.hashCode;
}
