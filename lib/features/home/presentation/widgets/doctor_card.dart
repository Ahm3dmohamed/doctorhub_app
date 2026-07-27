import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/features/home/presentation/widgets/recommendation_doctor_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorCard extends StatelessWidget {
  final DoctorModel doctor;
  final VoidCallback? onTap;

  const DoctorCard({super.key, required this.doctor, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:
          onTap ??
          () {
            Navigator.of(
              context,
            ).pushNamed(Routes.doctorDetails, arguments: doctor);
          },
      child: Container(
        clipBehavior: Clip.none,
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
                width: 90.r,
                height: 90.r,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: AppSpacing.s16),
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
                      Text(
                        '(${doctor.reviewsCount} reviews)',
                        style: TextStyles.font12GrayRegular.copyWith(
                          color: AppColors.subtleText,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
