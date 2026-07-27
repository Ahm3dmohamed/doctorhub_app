import 'package:doctorhub_app/features/doctor_details/data/models/doctor_details_model.dart';

class DoctorDetailsState {
  final int selectedTabIndex;
  final DoctorDetailsModel details;

  const DoctorDetailsState({
    required this.selectedTabIndex,
    required this.details,
  });

  DoctorDetailsState copyWith({
    int? selectedTabIndex,
    DoctorDetailsModel? details,
  }) {
    return DoctorDetailsState(
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
      details: details ?? this.details,
    );
  }
}
