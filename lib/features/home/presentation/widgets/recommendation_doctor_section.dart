import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/utils/assets_paths/assets_images.dart';
import 'package:doctorhub_app/features/home/presentation/widgets/doctor_card.dart';
import 'package:flutter/material.dart';

class DoctorModel {
  final String name;
  final String speciality;
  final String hospital;
  final double rating;
  final int reviewsCount;
  final String imagePath;

  const DoctorModel({
    required this.name,
    required this.speciality,
    required this.hospital,
    required this.rating,
    required this.reviewsCount,
    required this.imagePath,
  });
}

/// Recommendation Doctor list section matching design.
class RecommendationDoctorSection extends StatelessWidget {
  const RecommendationDoctorSection({super.key});

  static final List<DoctorModel> doctors = [
    DoctorModel(
      name: 'Dr. Randy Wigham',
      speciality: 'General',
      hospital: 'RSUD Gatot Subroto',
      rating: 4.8,
      reviewsCount: 4279,
      imagePath: PngImages.doctorImg,
    ),
    DoctorModel(
      name: 'Dr. Hathish Sullivan',
      speciality: 'Neurologic',
      hospital: 'RSUD Cipto Mangunkusumo',
      rating: 4.9,
      reviewsCount: 3820,
      imagePath: PngImages.doctorImage,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: doctors.length,
      separatorBuilder: (_, __) => SizedBox(height: AppSpacing.s16),
      itemBuilder: (context, index) {
        return DoctorCard(doctor: doctors[index]);
      },
    );
  }
}
