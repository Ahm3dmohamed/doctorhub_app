import 'package:doctorhub_app/features/auth/domain/entities/app_user.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Contract for authentication operations in DoctorHub.
abstract class AuthRepository {
  /// Stream listening for Supabase auth state changes (signedIn, signedOut, tokenRefreshed, etc.)
  Stream<AuthState> get authStateChanges;

  /// Current Supabase session if any
  Session? get currentSession;

  /// Raw Supabase auth user if logged in
  User? get currentAuthUser;

  /// Whether there is an active session
  bool get isAuthenticated;

  /// Get current authenticated user profile
  Future<AppUser?> getCurrentUserProfile();

  /// Authenticate with email & password against the existing Supabase project
  Future<AppUser> signInWithPassword({
    required String email,
    required String password,
    bool rememberMe = false,
  });

  /// Register a new user in the existing Supabase project
  Future<AppUser> register({
    required String email,
    required String password,
    required String phone,
    String? fullName,
  });

  /// Local sign-out (preserves sessions on other devices like DoctorDashboard Web)
  Future<void> signOut();

  /// Send password reset email
  Future<void> resetPassword({required String email});
}
