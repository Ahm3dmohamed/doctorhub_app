import 'dart:developer' as developer;
import 'package:doctorhub_app/features/auth/data/models/app_user_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AuthRemoteDataSource {
  Stream<AuthState> get authStateChanges;
  Session? get currentSession;
  User? get currentUser;
  bool get isAuthenticated;

  Future<AppUserModel> signInWithPassword({
    required String email,
    required String password,
  });

  Future<AppUserModel> signUp({
    required String email,
    required String password,
    required String phone,
    String? fullName,
  });

  Future<AppUserModel?> fetchUserProfile(String userId);

  Future<void> signOut();

  Future<void> resetPassword({required String email});
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient _client;

  AuthRemoteDataSourceImpl({required SupabaseClient client}) : _client = client;

  @override
  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  @override
  Session? get currentSession => _client.auth.currentSession;

  @override
  User? get currentUser => _client.auth.currentUser;

  @override
  bool get isAuthenticated => _client.auth.currentSession != null;

  @override
  Future<AppUserModel> signInWithPassword({
    required String email,
    required String password,
  }) async {
    final response = await _client.auth.signInWithPassword(
      email: email.trim(),
      password: password,
    );

    final user = response.user;
    if (user == null) {
      throw const AuthException('Authentication failed: no user returned.');
    }

    // Attempt to load associated profile from the existing database
    final profileData = await _safeFetchProfile(user.id);
    return AppUserModel.fromSupabase(user: user, profileData: profileData);
  }

  @override
  Future<AppUserModel> signUp({
    required String email,
    required String password,
    required String phone,
    String? fullName,
  }) async {
    // Only pass non-privileged user metadata.
    // Privileged roles (such as doctor or admin) are assigned strictly
    // via backend database triggers or admin workflows.
    final metadata = <String, dynamic>{
      'phone': phone.trim(),
      if (fullName != null && fullName.trim().isNotEmpty)
        'full_name': fullName.trim(),
    };

    final response = await _client.auth.signUp(
      email: email.trim(),
      password: password,
      data: metadata,
    );

    final user = response.user;
    if (user == null) {
      throw const AuthException('Registration failed: no user was created.');
    }

    final profileData = await _safeFetchProfile(user.id);
    return AppUserModel.fromSupabase(user: user, profileData: profileData);
  }

  @override
  Future<AppUserModel?> fetchUserProfile(String userId) async {
    final user = _client.auth.currentUser;
    if (user == null) return null;

    final profileData = await _safeFetchProfile(userId);
    return AppUserModel.fromSupabase(user: user, profileData: profileData);
  }

  @override
  Future<void> signOut() async {
    // Crucial: Use SignOutScope.local to only terminate the mobile app's session,
    // preserving any existing DoctorDashboard Web sessions.
    await _client.auth.signOut(scope: SignOutScope.local);
  }

  @override
  Future<void> resetPassword({required String email}) async {
    await _client.auth.resetPasswordForEmail(email.trim());
  }

  /// Safely queries the `profiles` table.
  /// If the table does not exist or network/RLS temporarily restricts access,
  /// returns null without interrupting the authentication flow.
  Future<Map<String, dynamic>?> _safeFetchProfile(String userId) async {
    try {
      final data = await _client
          .from('profiles')
          .select()
          .eq('id', userId)
          .maybeSingle();
      return data;
    } catch (e) {
      developer.log(
        'Notice: Could not retrieve profile from "profiles" table ($e). Falling back to auth metadata.',
        name: 'AuthRemoteDataSource',
      );
      return null;
    }
  }
}
