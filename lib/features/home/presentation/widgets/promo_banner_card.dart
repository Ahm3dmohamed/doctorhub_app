import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/core/utils/assets_paths/assets_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Blue promotional banner card: booking CTA + doctor image.
class PromoBannerCard extends StatelessWidget {
  final VoidCallback? onFindNearby;

  const PromoBannerCard({super.key, this.onFindNearby});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 167.h,
      width: double.infinity,
      clipBehavior: Clip.none,
      decoration: BoxDecoration(
        borderRadius: AppRadius.border20,
        gradient: const LinearGradient(
          colors: [Color(0xFF247CFF), Color(0xFF56A0FF)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Background decorative circles
          Positioned(
            right: -20.w,
            top: -20.h,
            child: Container(
              width: 120.r,
              height: 120.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.07),
              ),
            ),
          ),
          // Doctor image on right
          Positioned(
            right: 10.w,
            top: -50.h,
            child: Image.asset(
              PngImages.femaleBanner,
              width: 137.w,
              height: 215.h,
              fit: BoxFit.cover,
            ),
          ),
          // Text & CTA on left
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.s16,
              vertical: AppSpacing.s16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Book and\nschedule with\nnearest doctor',
                  style: TextStyles.font16WhiteSemiBold.copyWith(
                    fontSize: 18.sp,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: AppSpacing.s12),
                GestureDetector(
                  onTap: onFindNearby,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.s16,
                      vertical: AppSpacing.s8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: AppRadius.border20,
                    ),
                    child: Text(
                      'Find Nearby',
                      style: TextStyles.font13BlueSemiBold,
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
