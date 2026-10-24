import 'package:flutter/foundation.dart';

/// Domain entity representing a DoctorHub user authenticated via Supabase.
@immutable
class AppUser {
  final String id;
  final String email;
  final String? fullName;
  final String? phone;
  final String? avatarUrl;
  final String role;
  final bool isEmailConfirmed;
  final DateTime? createdAt;

  const AppUser({
    required this.id,
    required this.email,
    this.fullName,
    this.phone,
    this.avatarUrl,
    this.role = 'patient',
    this.isEmailConfirmed = false,
    this.createdAt,
  });

  /// Role helpers
  bool get isPatient => role.toLowerCase() == 'patient';
  bool get isDoctor => role.toLowerCase() == 'doctor';
  bool get isAdmin => role.toLowerCase() == 'admin';

  /// Returns a display name with graceful fallback
  String get displayName {
    if (fullName != null && fullName!.trim().isNotEmpty) {
      return fullName!.trim();
    }
    if (email.isNotEmpty) {
      final prefix = email.split('@').first;
      return prefix.isNotEmpty ? prefix : 'User';
    }
    return 'User';
  }

  /// First name for greetings
  String get firstName {
    final name = displayName;
    final parts = name.split(' ');
    return parts.isNotEmpty ? parts.first : name;
  }

  AppUser copyWith({
    String? id,
    String? email,
    String? fullName,
    String? phone,
    String? avatarUrl,
    String? role,
    bool? isEmailConfirmed,
    DateTime? createdAt,
  }) {
    return AppUser(
      id: id ?? this.id,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      role: role ?? this.role,
      isEmailConfirmed: isEmailConfirmed ?? this.isEmailConfirmed,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppUser &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          email == other.email &&
          fullName == other.fullName &&
          phone == other.phone &&
          avatarUrl == other.avatarUrl &&
          role == other.role &&
          isEmailConfirmed == other.isEmailConfirmed;

  @override
  int get hashCode =>
      id.hashCode ^
      email.hashCode ^
      fullName.hashCode ^
      phone.hashCode ^
      avatarUrl.hashCode ^
      role.hashCode ^
      isEmailConfirmed.hashCode;

  @override
  String toString() {
    return 'AppUser(id: $id, email: $email, fullName: $fullName, role: $role, isEmailConfirmed: $isEmailConfirmed)';
  }
}
