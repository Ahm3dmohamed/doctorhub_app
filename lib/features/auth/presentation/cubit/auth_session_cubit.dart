import 'dart:async';
import 'dart:developer' as developer;
import 'package:doctorhub_app/features/auth/domain/entities/app_user.dart';
import 'package:doctorhub_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/auth_session_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Cubit responsible for app-wide session persistence, restoration,
/// and listening for Supabase auth state changes.
class AuthSessionCubit extends Cubit<AuthSessionState> {
  final AuthRepository _authRepository;
  StreamSubscription<AuthState>? _authSubscription;

  AuthSessionCubit({required AuthRepository authRepository})
    : _authRepository = authRepository,
      super(const AuthSessionInitial()) {
    _initSessionListener();
  }

  /// Initialize auth state change listener without creating duplicate streams.
  void _initSessionListener() {
    if (_authSubscription != null) return;

    _authSubscription = _authRepository.authStateChanges.listen(
      (data) async {
        final event = data.event;
        final session = data.session;

        developer.log(
          'Supabase AuthChangeEvent: $event',
          name: 'AuthSessionCubit',
        );

        switch (event) {
          case AuthChangeEvent.signedIn:
          case AuthChangeEvent.tokenRefreshed:
          case AuthChangeEvent.userUpdated:
            if (session != null) {
              final user = await _authRepository.getCurrentUserProfile();
              if (user != null) {
                emit(AuthSessionAuthenticated(user: user));
              }
            }
            break;
          case AuthChangeEvent.signedOut:
            emit(const AuthSessionUnauthenticated());
            break;
          default:
            break;
        }
      },
      onError: (error) {
        developer.log(
          'Auth subscription error: $error',
          name: 'AuthSessionCubit',
        );
        emit(AuthSessionError(message: error.toString()));
      },
    );
  }

  /// Restores session on app startup (e.g. from splash / initial load)
  Future<void> restoreSession() async {
    emit(const AuthSessionLoading());
    try {
      if (_authRepository.isAuthenticated) {
        final user = await _authRepository.getCurrentUserProfile();
        if (user != null) {
          emit(AuthSessionAuthenticated(user: user));
          return;
        }
      }
      emit(const AuthSessionUnauthenticated());
    } catch (e) {
      developer.log('Error restoring session: $e', name: 'AuthSessionCubit');
      emit(const AuthSessionUnauthenticated());
    }
  }

  /// Perform local sign-out
  Future<void> signOut() async {
    try {
      await _authRepository.signOut();
      emit(const AuthSessionUnauthenticated());
    } catch (e) {
      developer.log('Error signing out: $e', name: 'AuthSessionCubit');
      emit(AuthSessionError(message: e.toString()));
    }
  }

  /// Returns current authenticated user if any
  AppUser? get currentUser {
    final s = state;
    if (s is AuthSessionAuthenticated) {
      return s.user;
    }
    return null;
  }

  @override
  Future<void> close() {
    _authSubscription?.cancel();
    _authSubscription = null;
    return super.close();
  }
}
