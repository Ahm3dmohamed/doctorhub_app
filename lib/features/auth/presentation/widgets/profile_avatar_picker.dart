import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Profile avatar component with edit badge for the Fill Profile screen.
class ProfileAvatarPicker extends StatelessWidget {
  final VoidCallback? onEditTap;

  const ProfileAvatarPicker({
    super.key,
    this.onEditTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          Container(
            width: 120.r,
            height: 120.r,
            decoration: BoxDecoration(
              color: const Color(0xFFE0E0E0).withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
            child: Icon(
              CupertinoIcons.person_fill,
              size: 70.r,
              color: const Color(0xFFBDBDBD),
            ),
          ),
          Positioned(
            bottom: 4.r,
            right: 4.r,
            child: InkWell(
              onTap: onEditTap,
              borderRadius: BorderRadius.circular(16.r),
              child: Container(
                padding: EdgeInsets.all(6.r),
                decoration: BoxDecoration(
                  color: AppColors.scaffoldBackgroundColor,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.primaryColor,
                    width: 1.5,
                  ),
                ),
                child: Icon(
                  CupertinoIcons.pencil,
                  size: 14.r,
                  color: AppColors.primaryColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
