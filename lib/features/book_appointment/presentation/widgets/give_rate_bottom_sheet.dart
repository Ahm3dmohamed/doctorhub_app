import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/core/widgets/app_primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Modal bottom sheet for rating doctor & sharing feedback review.
class GiveRateBottomSheet extends StatefulWidget {
  final VoidCallback onSubmitted;

  const GiveRateBottomSheet({super.key, required this.onSubmitted});

  static void show(BuildContext context, {required VoidCallback onSubmitted}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => GiveRateBottomSheet(onSubmitted: onSubmitted),
    );
  }

  @override
  State<GiveRateBottomSheet> createState() => _GiveRateBottomSheetState();
}

class _GiveRateBottomSheetState extends State<GiveRateBottomSheet> {
  int _selectedRating = 5;
  final TextEditingController _reviewController = TextEditingController();

  @override
  void dispose() {
    _reviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(24),
          ),
        ),
        padding: EdgeInsets.fromLTRB(24.w, 20.h, 24.w, 32.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColors.inputBorderColor,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            SizedBox(height: AppSpacing.s20),

            Text(
              'Give Rate',
              style: GoogleFonts.inter(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: AppSpacing.s20),

            // 5-Star Interactive Rating Bar
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                final starIndex = index + 1;
                return GestureDetector(
                  onTap: () => setState(() => _selectedRating = starIndex),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: Icon(
                      Icons.star_rounded,
                      size: 36.r,
                      color: starIndex <= _selectedRating
                          ? const Color(0xFFFFC107)
                          : AppColors.inputBorderColor,
                    ),
                  ),
                );
              }),
            ),
            SizedBox(height: AppSpacing.s16),

            Text(
              'Share your feedback about\nthe doctor',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 13.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.subtleText,
                height: 1.5,
              ),
            ),
            SizedBox(height: AppSpacing.s20),

            // Review Input Box
            Container(
              decoration: BoxDecoration(
                color: AppColors.inputFillColor,
                borderRadius: AppRadius.border16,
                border: Border.all(color: AppColors.inputBorderColor),
              ),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: TextField(
                controller: _reviewController,
                maxLines: 4,
                style: TextStyles.font14GrayRegular.copyWith(
                  color: AppColors.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: 'Your review',
                  hintStyle: TextStyles.font14GrayRegular,
                  border: InputBorder.none,
                ),
              ),
            ),
            SizedBox(height: AppSpacing.s28),

            // Done Action Button
            AppPrimaryButton(
              label: 'Done',
              onPressed: () {
                Navigator.pop(context);
                widget.onSubmitted();
              },
            ),
          ],
        ),
      ),
    );
  }
}
