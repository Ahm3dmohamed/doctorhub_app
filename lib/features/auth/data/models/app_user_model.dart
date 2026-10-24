import 'package:doctorhub_app/features/auth/domain/entities/app_user.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Data model representing a user from Supabase Auth and the `profiles` table.
class AppUserModel extends AppUser {
  const AppUserModel({
    required super.id,
    required super.email,
    super.fullName,
    super.phone,
    super.avatarUrl,
    super.role = 'patient',
    super.isEmailConfirmed = false,
    super.createdAt,
  });

  /// Factory constructor to map Supabase [User] and optional `profiles` row.
  factory AppUserModel.fromSupabase({
    required User user,
    Map<String, dynamic>? profileData,
  }) {
    final meta = user.userMetadata ?? {};

    final fullName =
        profileData?['full_name'] as String? ??
        profileData?['name'] as String? ??
        meta['full_name'] as String? ??
        meta['name'] as String? ??
        meta['displayName'] as String?;

    final phone =
        profileData?['phone'] as String? ??
        (user.phone?.isNotEmpty == true ? user.phone : null) ??
        meta['phone'] as String?;

    final avatarUrl =
        profileData?['avatar_url'] as String? ??
        profileData?['avatar_path'] as String? ??
        meta['avatar_url'] as String? ??
        meta['picture'] as String?;

    final role =
        profileData?['role'] as String? ?? meta['role'] as String? ?? 'patient';

    final isEmailConfirmed =
        user.emailConfirmedAt != null ||
        (user.identities != null &&
            user.identities!.any(
              (id) => id.identityData?['email_verified'] == true,
            ));

    DateTime? createdAt;
    if (user.createdAt.isNotEmpty) {
      createdAt = DateTime.tryParse(user.createdAt);
    } else if (profileData?['created_at'] != null) {
      createdAt = DateTime.tryParse(profileData!['created_at'].toString());
    }

    return AppUserModel(
      id: user.id,
      email: user.email ?? profileData?['email'] as String? ?? '',
      fullName: fullName,
      phone: phone,
      avatarUrl: avatarUrl,
      role: role,
      isEmailConfirmed: isEmailConfirmed,
      createdAt: createdAt,
    );
  }

  factory AppUserModel.fromJson(Map<String, dynamic> json) {
    return AppUserModel(
      id: json['id'] as String? ?? '',
      email: json['email'] as String? ?? '',
      fullName: json['full_name'] as String? ?? json['name'] as String?,
      phone: json['phone'] as String?,
      avatarUrl:
          json['avatar_url'] as String? ?? json['avatar_path'] as String?,
      role: json['role'] as String? ?? 'patient',
      isEmailConfirmed: json['is_email_confirmed'] as bool? ?? false,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'].toString())
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'full_name': fullName,
      'phone': phone,
      'avatar_url': avatarUrl,
      'role': role,
      'is_email_confirmed': isEmailConfirmed,
      'created_at': createdAt?.toIso8601String(),
    };
  }

  AppUser toEntity() => this;
}
