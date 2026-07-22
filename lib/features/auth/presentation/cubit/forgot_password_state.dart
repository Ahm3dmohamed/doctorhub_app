import 'package:flutter/foundation.dart';

/// Pure UI state for the Forgot Password & Security Setup flow.
/// Holds UI-only states like active OTP pin code digits and form state.
@immutable
class ForgotPasswordState {
  final String otpCode;
  final bool isSubmitting;

  const ForgotPasswordState({
    this.otpCode = '',
    this.isSubmitting = false,
  });

  ForgotPasswordState copyWith({
    String? otpCode,
    bool? isSubmitting,
  }) {
    return ForgotPasswordState(
      otpCode: otpCode ?? this.otpCode,
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ForgotPasswordState &&
          runtimeType == other.runtimeType &&
          otpCode == other.otpCode &&
          isSubmitting == other.isSubmitting;

  @override
  int get hashCode => otpCode.hashCode ^ isSubmitting.hashCode;
}
