import 'package:doctorhub_app/features/doctor_details/data/doctor_details_mock_data.dart';
import 'package:doctorhub_app/features/doctor_details/presentation/cubit/doctor_details_state.dart';
import 'package:doctorhub_app/features/home/data/models/doctor_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DoctorDetailsCubit extends Cubit<DoctorDetailsState> {
  DoctorDetailsCubit({DoctorModel? initialDoctor})
      : super(
          DoctorDetailsState(
            selectedTabIndex: 0,
            details: DoctorDetailsMockData.getDoctorDetails(initialDoctor),
          ),
        );

  void changeTab(int index) {
    if (state.selectedTabIndex != index) {
      emit(state.copyWith(selectedTabIndex: index));
    }
  }
}
