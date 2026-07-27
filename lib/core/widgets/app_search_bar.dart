import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// A reusable search input field matching the app design system.
///
/// Provides an icon-prefixed text field with a pill border and fill background.
class AppSearchBar extends StatelessWidget {
  const AppSearchBar({
    super.key,
    this.controller,
    this.onChanged,
    this.hintText = 'Search',
  });

  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48.h,
      decoration: BoxDecoration(
        color: AppColors.inputFillColor,
        borderRadius: AppRadius.border16,
        border: Border.all(color: AppColors.inputBorderColor),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: TextStyles.font14GrayRegular.copyWith(
          color: AppColors.textPrimary,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyles.font14GrayRegular,
          prefixIcon: Icon(
            CupertinoIcons.search,
            size: 18.r,
            color: AppColors.subtleText,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 14.h),
        ),
      ),
    );
  }
}
