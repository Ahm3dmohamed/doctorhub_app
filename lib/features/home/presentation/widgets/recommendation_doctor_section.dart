import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/features/home/data/home_mock_data.dart';
import 'package:doctorhub_app/features/home/presentation/widgets/doctor_card.dart';
import 'package:flutter/material.dart';

export 'package:doctorhub_app/features/home/data/models/doctor_model.dart';

/// Recommendation Doctor list section matching design.
class RecommendationDoctorSection extends StatelessWidget {
  const RecommendationDoctorSection({super.key});

  @override
  Widget build(BuildContext context) {
    final doctors = HomeMockData.doctors.take(2).toList();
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
