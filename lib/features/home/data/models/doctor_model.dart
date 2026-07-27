/// Domain model representing a doctor entity.
///
/// Immutable and serialisation-agnostic — suitable for both
/// local mock data and future API deserialization.
class DoctorModel {
  const DoctorModel({
    required this.name,
    required this.speciality,
    required this.hospital,
    required this.rating,
    required this.reviewsCount,
    required this.imagePath,
  });

  final String name;
  final String speciality;
  final String hospital;
  final double rating;
  final int reviewsCount;

  /// Asset path for the doctor's profile photo.
  final String imagePath;
}
