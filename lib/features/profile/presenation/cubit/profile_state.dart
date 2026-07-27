import 'package:doctorhub_app/features/profile/data/models/profile_models.dart';

abstract class ProfileState {}

class ProfileInitialState extends ProfileState {}

class ProfileLoadedState extends ProfileState {
  final UserProfileModel user;
  final int activeTab; // 0 for My Appointment, 1 for Medical Records

  ProfileLoadedState({
    required this.user,
    this.activeTab = 0,
  });

  ProfileLoadedState copyWith({
    UserProfileModel? user,
    int? activeTab,
  }) {
    return ProfileLoadedState(
      user: user ?? this.user,
      activeTab: activeTab ?? this.activeTab,
    );
  }
}
