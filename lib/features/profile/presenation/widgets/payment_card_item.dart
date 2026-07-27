import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/features/profile/data/models/profile_models.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Payment gateway item card used on the Payment screen.
class PaymentCardItem extends StatelessWidget {
  const PaymentCardItem({
    super.key,
    required this.item,
  });

  final PaymentMethodModel item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.border16,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: AppColors.inputBorderColor.withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        children: [
          // Logo Icon Container
          Container(
            width: 44.r,
            height: 44.r,
            decoration: BoxDecoration(
              color: AppColors.inputFillColor,
              borderRadius: AppRadius.border12,
            ),
            child: Icon(
              CupertinoIcons.creditcard_fill,
              color: AppColors.primaryColor,
              size: 22.r,
            ),
          ),
          SizedBox(width: 14.w),

          // Name and Account info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: GoogleFonts.inter(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  item.maskedAccount,
                  style: GoogleFonts.inter(
                    fontSize: 11.sp,
                    color: AppColors.subtleText,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),

          // Connection status badge
          if (item.isConnected)
            Text(
              'Connected',
              style: GoogleFonts.inter(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryColor,
              ),
            ),
        ],
      ),
    );
  }
}
