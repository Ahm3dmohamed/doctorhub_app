import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/features/doctor_details/data/models/doctor_details_model.dart';
import 'package:doctorhub_app/features/doctor_details/presentation/widgets/review_item_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Reviews tab content view displaying a scrollable list of reviewer cards.
class DoctorReviewsTabContent extends StatelessWidget {
  final DoctorDetailsModel details;

  const DoctorReviewsTabContent({super.key, required this.details});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
      physics: const BouncingScrollPhysics(),
      itemCount: details.reviews.length,
      separatorBuilder: (_, __) => SizedBox(height: AppSpacing.s20),
      itemBuilder: (context, index) {
        return ReviewItemCard(review: details.reviews[index]);
      },
    );
  }
}
