import 'package:doctorhub_app/features/auth/domain/entities/app_user.dart';
import 'package:flutter/foundation.dart';

@immutable
abstract class AuthSessionState {
  const AuthSessionState();
}

class AuthSessionInitial extends AuthSessionState {
  const AuthSessionInitial();
}

class AuthSessionLoading extends AuthSessionState {
  const AuthSessionLoading();
}

class AuthSessionAuthenticated extends AuthSessionState {
  final AppUser user;
  const AuthSessionAuthenticated({required this.user});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AuthSessionAuthenticated &&
          runtimeType == other.runtimeType &&
          user == other.user;

  @override
  int get hashCode => user.hashCode;
}

class AuthSessionUnauthenticated extends AuthSessionState {
  const AuthSessionUnauthenticated();
}

class AuthSessionError extends AuthSessionState {
  final String message;
  const AuthSessionError({required this.message});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AuthSessionError &&
          runtimeType == other.runtimeType &&
          message == other.message;

  @override
  int get hashCode => message.hashCode;
}
