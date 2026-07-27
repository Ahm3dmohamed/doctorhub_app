import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/features/profile/data/models/profile_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Timeline row widget for a medical observation or lab test record.
class MedicalRecordItemTile extends StatelessWidget {
  const MedicalRecordItemTile({
    super.key,
    required this.record,
  });

  final MedicalRecordModel record;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Date label column
          SizedBox(
            width: 50.w,
            child: Text(
              record.date,
              style: GoogleFonts.inter(
                fontSize: 13.sp,
                color: AppColors.subtleText,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          SizedBox(width: 12.w),

          // Title & Details column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  record.title,
                  style: GoogleFonts.inter(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                if (record.details.isNotEmpty) SizedBox(height: 6.h),
                ...record.details.map(
                  (detail) => Padding(
                    padding: EdgeInsets.only(bottom: 2.h),
                    child: Text(
                      detail,
                      style: GoogleFonts.inter(
                        fontSize: 12.sp,
                        color: AppColors.subtleText,
                        height: 1.3,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
