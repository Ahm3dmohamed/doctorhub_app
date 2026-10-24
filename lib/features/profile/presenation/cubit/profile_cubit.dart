import 'package:doctorhub_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:doctorhub_app/features/profile/data/models/profile_models.dart';
import 'package:doctorhub_app/features/profile/data/profile_mock_data.dart';
import 'package:doctorhub_app/features/profile/presenation/cubit/profile_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final AuthRepository? _authRepository;

  ProfileCubit({AuthRepository? authRepository})
    : _authRepository = authRepository,
      super(
        ProfileLoadedState(user: ProfileMockData.defaultUser, activeTab: 0),
      ) {
    loadUserProfile();
  }

  /// Loads real user profile from Supabase with fallback to mock data.
  Future<void> loadUserProfile() async {
    try {
      final appUser = await _authRepository?.getCurrentUserProfile();
      if (appUser != null && state is ProfileLoadedState) {
        final currentState = state as ProfileLoadedState;
        final profileUser = UserProfileModel(
          name: appUser.displayName,
          email: appUser.email,
          avatarPath:
              (appUser.avatarUrl != null && appUser.avatarUrl!.isNotEmpty)
              ? appUser.avatarUrl!
              : ProfileMockData.defaultUser.avatarPath,
          phone: appUser.phone ?? ProfileMockData.defaultUser.phone,
        );
        emit(currentState.copyWith(user: profileUser));
      }
    } catch (_) {
      // Gracefully preserve default/cached profile data on connection error
    }
  }

  void changeTab(int index) {
    if (state is ProfileLoadedState) {
      final currentState = state as ProfileLoadedState;
      emit(currentState.copyWith(activeTab: index));
    }
  }

  void updateUserProfile(UserProfileModel newUser) {
    if (state is ProfileLoadedState) {
      final currentState = state as ProfileLoadedState;
      emit(currentState.copyWith(user: newUser));
    }
  }
}
