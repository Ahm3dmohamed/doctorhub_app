import 'package:doctorhub_app/features/doctor_details/data/models/doctor_review_model.dart';
import 'package:doctorhub_app/features/home/data/models/doctor_model.dart';

/// Detailed data model representing complete Doctor profile info
/// for About, Location, and Reviews tabs.
class DoctorDetailsModel {
  final DoctorModel doctor;
  final String aboutMe;
  final String workingTime;
  final String strNumber;
  final String practicePlaceName;
  final String practicePlaceAddress;
  final String practiceExperienceHospital;
  final String practiceExperienceYears;
  final List<DoctorReviewModel> reviews;

  const DoctorDetailsModel({
    required this.doctor,
    required this.aboutMe,
    required this.workingTime,
    required this.strNumber,
    required this.practicePlaceName,
    required this.practicePlaceAddress,
    required this.practiceExperienceHospital,
    required this.practiceExperienceYears,
    required this.reviews,
  });
}
