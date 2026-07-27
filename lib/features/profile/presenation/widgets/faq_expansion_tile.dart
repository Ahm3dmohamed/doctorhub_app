import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/features/profile/data/models/profile_models.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Accordion item tile for FAQ questions and expandable answers.
class FaqExpansionTile extends StatelessWidget {
  const FaqExpansionTile({
    super.key,
    required this.faq,
    required this.isExpanded,
    required this.onTap,
  });

  final FaqModel faq;
  final bool isExpanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                    faq.question,
                    style: GoogleFonts.inter(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                SizedBox(width: 8.w),
                Icon(
                  isExpanded
                      ? CupertinoIcons.chevron_up
                      : CupertinoIcons.chevron_down,
                  size: 16.r,
                  color: AppColors.textPrimary,
                ),
              ],
            ),
          ),
        ),
        if (isExpanded)
          Padding(
            padding: EdgeInsets.only(bottom: 16.h),
            child: Text(
              faq.answer,
              style: GoogleFonts.inter(
                fontSize: 12.sp,
                color: AppColors.subtleText,
                height: 1.4,
              ),
            ),
          ),
      ],
    );
  }
}
