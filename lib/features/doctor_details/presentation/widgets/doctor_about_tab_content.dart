import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/features/doctor_details/data/models/doctor_details_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// About tab content view displaying biography, working time,
/// STR registration number, and practice experience.
class DoctorAboutTabContent extends StatelessWidget {
  final DoctorDetailsModel details;

  const DoctorAboutTabContent({super.key, required this.details});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle('About me'),
          SizedBox(height: AppSpacing.s10),
          Text(
            details.aboutMe,
            style: GoogleFonts.inter(
              fontSize: 13.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.subtleText,
              height: 1.6,
            ),
          ),
          SizedBox(height: AppSpacing.s24),
          _buildSectionTitle('Working Time'),
          SizedBox(height: AppSpacing.s10),
          Text(
            details.workingTime,
            style: GoogleFonts.inter(
              fontSize: 13.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.subtleText,
            ),
          ),
          SizedBox(height: AppSpacing.s24),
          _buildSectionTitle('STR'),
          SizedBox(height: AppSpacing.s10),
          Text(
            details.strNumber,
            style: GoogleFonts.inter(
              fontSize: 13.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.subtleText,
            ),
          ),
          SizedBox(height: AppSpacing.s24),
          _buildSectionTitle('Pengalaman Praktik'),
          SizedBox(height: AppSpacing.s10),
          Text(
            details.practiceExperienceHospital,
            style: TextStyles.font14DarkBlueMedium.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 14.sp,
            ),
          ),
          SizedBox(height: AppSpacing.s4),
          Text(
            details.practiceExperienceYears,
            style: GoogleFonts.inter(
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.subtleText,
            ),
          ),
          SizedBox(height: AppSpacing.s32),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.inter(
        fontSize: 15.sp,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
    );
  }
}
