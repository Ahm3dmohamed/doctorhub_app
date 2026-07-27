/// Data model representing a user review for a doctor.
class DoctorReviewModel {
  final String reviewerName;
  final String reviewerAvatar;
  final double rating;
  final String date;
  final String reviewText;

  const DoctorReviewModel({
    required this.reviewerName,
    required this.reviewerAvatar,
    required this.rating,
    required this.date,
    required this.reviewText,
  });
}
