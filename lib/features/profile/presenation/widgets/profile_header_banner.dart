import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Blue top header banner used on the Profile main screen.
///
/// Features a back button, center title, and settings gear button.
class ProfileHeaderBanner extends StatelessWidget {
  const ProfileHeaderBanner({
    super.key,
    this.title = 'Profile',
    this.onBackTap,
    this.onSettingsTap,
  });

  final String title;
  final VoidCallback? onBackTap;
  final VoidCallback? onSettingsTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.25,
      width: double.infinity,
      color: AppColors.primaryColor,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back Button
              GestureDetector(
                onTap:
                    onBackTap ??
                    () {
                      if (Navigator.of(context).canPop()) {
                        Navigator.of(context).pop();
                      }
                    },
                child: Icon(
                  CupertinoIcons.chevron_back,
                  color: Colors.white,
                  size: 22.r,
                ),
              ),

              // Title
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),

              // Settings Gear Button
              GestureDetector(
                onTap:
                    onSettingsTap ??
                    () {
                      Navigator.pushNamed(context, Routes.settings);
                    },
                child: Icon(
                  CupertinoIcons.gear,
                  color: Colors.white,
                  size: 22.r,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
