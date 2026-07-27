import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/features/home/data/models/doctor_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Top header card widget displaying doctor avatar, name, specialty,
/// hospital, rating, and quick action button.
class DoctorDetailsHeaderCard extends StatelessWidget {
  final DoctorModel doctor;
  final VoidCallback? onChatPressed;

  const DoctorDetailsHeaderCard({
    super.key,
    required this.doctor,
    this.onChatPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.s12),
      decoration: BoxDecoration(
        color: AppColors.scaffoldBackgroundColor,
        borderRadius: AppRadius.border16,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: AppRadius.border16,
            child: Image.asset(
              doctor.imagePath,
              width: 84.r,
              height: 84.r,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: AppSpacing.s14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doctor.name,
                  style: TextStyles.font14DarkBlueMedium.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: AppSpacing.s6),
                Text(
                  '${doctor.speciality}  |  ${doctor.hospital}',
                  style: TextStyles.font12GrayRegular.copyWith(
                    color: AppColors.subtleText,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: AppSpacing.s8),
                Row(
                  children: [
                    Icon(
                      Icons.star_rounded,
                      color: const Color(0xFFFFC107),
                      size: 18.r,
                    ),
                    SizedBox(width: AppSpacing.s4),
                    Text(
                      '${doctor.rating}',
                      style: TextStyles.font12GrayRegular.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(width: AppSpacing.s4),
                    Expanded(
                      child: Text(
                        '(${doctor.reviewsCount} reviews)',
                        style: TextStyles.font12GrayRegular.copyWith(
                          color: AppColors.subtleText,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(width: AppSpacing.s8),
          GestureDetector(
            onTap: onChatPressed,
            child: Container(
              width: 38.r,
              height: 38.r,
              decoration: BoxDecoration(
                color: const Color(0xFFF4F8FF),
                borderRadius: AppRadius.border12,
              ),
              child: Icon(
                CupertinoIcons.chat_bubble_text,
                color: AppColors.primaryColor,
                size: 20.r,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
