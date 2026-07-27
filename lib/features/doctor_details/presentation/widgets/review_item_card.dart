import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/features/doctor_details/data/models/doctor_review_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Individual review item card component displaying reviewer profile picture,
/// name, date, star rating, and review text.
class ReviewItemCard extends StatelessWidget {
  final DoctorReviewModel review;

  const ReviewItemCard({super.key, required this.review});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20.r),
              child: Image.asset(
                review.reviewerAvatar,
                width: 40.r,
                height: 40.r,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: AppSpacing.s12),
            Expanded(
              child: Text(
                review.reviewerName,
                style: GoogleFonts.inter(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            Text(
              review.date,
              style: GoogleFonts.inter(
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.subtleText,
              ),
            ),
          ],
        ),
        SizedBox(height: AppSpacing.s8),
        Row(
          children: List.generate(
            5,
            (index) => Icon(
              Icons.star_rounded,
              color: index < review.rating.floor()
                  ? const Color(0xFFFFC107)
                  : AppColors.inputBorderColor,
              size: 18.r,
            ),
          ),
        ),
        SizedBox(height: AppSpacing.s8),
        Text(
          review.reviewText,
          style: GoogleFonts.inter(
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
            color: AppColors.subtleText,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
