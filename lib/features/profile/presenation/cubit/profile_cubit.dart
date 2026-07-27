import 'package:doctorhub_app/features/profile/data/models/profile_models.dart';
import 'package:doctorhub_app/features/profile/data/profile_mock_data.dart';
import 'package:doctorhub_app/features/profile/presenation/cubit/profile_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit()
      : super(
          ProfileLoadedState(
            user: ProfileMockData.defaultUser,
            activeTab: 0,
          ),
        );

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
