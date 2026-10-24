import 'dart:developer' as developer;
import 'package:doctorhub_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:doctorhub_app/features/auth/domain/entities/app_user.dart';
import 'package:doctorhub_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final SharedPreferences? _prefs;

  static const String _keyRememberMe = 'auth_remember_me';
  static const String _keySavedEmail = 'auth_saved_email';

  AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    SharedPreferences? prefs,
  }) : _remoteDataSource = remoteDataSource,
       _prefs = prefs;

  @override
  Stream<AuthState> get authStateChanges => _remoteDataSource.authStateChanges;

  @override
  Session? get currentSession => _remoteDataSource.currentSession;

  @override
  User? get currentAuthUser => _remoteDataSource.currentUser;

  @override
  bool get isAuthenticated => _remoteDataSource.isAuthenticated;

  @override
  Future<AppUser?> getCurrentUserProfile() async {
    final user = _remoteDataSource.currentUser;
    if (user == null) return null;
    return await _remoteDataSource.fetchUserProfile(user.id);
  }

  @override
  Future<AppUser> signInWithPassword({
    required String email,
    required String password,
    bool rememberMe = false,
  }) async {
    try {
      final userModel = await _remoteDataSource.signInWithPassword(
        email: email,
        password: password,
      );

      // Save or clear remember-me preference
      if (_prefs != null) {
        await _prefs.setBool(_keyRememberMe, rememberMe);
        if (rememberMe) {
          await _prefs.setString(_keySavedEmail, email.trim());
        } else {
          await _prefs.remove(_keySavedEmail);
        }
      }

      return userModel.toEntity();
    } on AuthException catch (e) {
      developer.log(
        'AuthException on signIn: ${e.message}',
        name: 'AuthRepositoryImpl',
      );
      throw AuthException(_mapAuthErrorMessage(e.message));
    } catch (e) {
      developer.log(
        'Unexpected error on signIn: $e',
        name: 'AuthRepositoryImpl',
      );
      throw const AuthException(
        'An unexpected error occurred. Please try again.',
      );
    }
  }

  @override
  Future<AppUser> register({
    required String email,
    required String password,
    required String phone,
    String? fullName,
  }) async {
    try {
      final userModel = await _remoteDataSource.signUp(
        email: email,
        password: password,
        phone: phone,
        fullName: fullName,
      );
      return userModel.toEntity();
    } on AuthException catch (e) {
      developer.log(
        'AuthException on register: ${e.message}',
        name: 'AuthRepositoryImpl',
      );
      throw AuthException(_mapAuthErrorMessage(e.message));
    } catch (e) {
      developer.log(
        'Unexpected error on register: $e',
        name: 'AuthRepositoryImpl',
      );
      throw const AuthException(
        'Registration failed. Please check your network and try again.',
      );
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _remoteDataSource.signOut();
    } catch (e) {
      developer.log('Error during signOut: $e', name: 'AuthRepositoryImpl');
      rethrow;
    }
  }

  @override
  Future<void> resetPassword({required String email}) async {
    try {
      await _remoteDataSource.resetPassword(email: email);
    } on AuthException catch (e) {
      throw AuthException(_mapAuthErrorMessage(e.message));
    }
  }

  /// Maps Supabase raw error strings to clear, user-friendly messages
  String _mapAuthErrorMessage(String rawMessage) {
    final lower = rawMessage.toLowerCase();
    if (lower.contains('invalid login credentials') ||
        lower.contains('invalid grant') ||
        lower.contains('invalid_credentials')) {
      return 'Invalid email or password. Please try again.';
    }
    if (lower.contains('email not confirmed') ||
        lower.contains('confirm your email')) {
      return 'Please verify your email address before logging in.';
    }
    if (lower.contains('already registered') ||
        lower.contains('user already exists')) {
      return 'An account with this email already exists. Please log in.';
    }
    if (lower.contains('password') && lower.contains('short')) {
      return 'Password must be at least 8 characters.';
    }
    if (lower.contains('network') ||
        lower.contains('socket') ||
        lower.contains('timeout')) {
      return 'Network connection error. Please check your internet connection.';
    }
    return rawMessage;
  }
}
