import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/core/widgets/app_back_button.dart';
import 'package:doctorhub_app/core/widgets/app_primary_button.dart';
import 'package:doctorhub_app/core/utils/assets_paths/assets_images.dart';
import 'package:doctorhub_app/features/profile/presenation/widgets/profile_avatar_badge.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Screen allowing the user to view and edit their personal profile information.
class PersonalInformationPage extends StatefulWidget {
  const PersonalInformationPage({super.key});

  @override
  State<PersonalInformationPage> createState() =>
      _PersonalInformationPageState();
}

class _PersonalInformationPageState extends State<PersonalInformationPage> {
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: 'Omar Ahmed');
    _emailController = TextEditingController(text: 'omarahmed14@gmail.com');
    _passwordController = TextEditingController(text: '••••••••••••');
    _phoneController = TextEditingController(text: '+1 938756 878');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBackgroundColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: AppBackButton(),
        ),
        title: Text(
          'Personal information',
          style: TextStyles.font24BlackBold.copyWith(fontSize: 18.sp),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          child: Column(
            children: [
              SizedBox(height: 10.h),

              // Avatar with Edit Pencil Badge Widget
              Center(
                child: ProfileAvatarBadge(
                  avatarPath: PngImages.doctorImg,
                  size: 96,
                  borderWidth: 0,
                  onEditTap: () {},
                ),
              ),
              SizedBox(height: 32.h),

              // Name Field
              _buildInputField(
                controller: _nameController,
                hintText: 'Full Name',
              ),
              SizedBox(height: 16.h),

              // Email Field
              _buildInputField(
                controller: _emailController,
                hintText: 'Email Address',
              ),
              SizedBox(height: 16.h),

              // Password Field
              _buildInputField(
                controller: _passwordController,
                hintText: 'Password',
                obscureText: true,
              ),
              SizedBox(height: 16.h),

              // Phone Field with Flag Prefix
              _buildPhoneInputField(
                controller: _phoneController,
              ),

              SizedBox(height: 16.h),
              Text(
                'When you set up your personal information settings, you should take care to provide accurate information.',
                style: GoogleFonts.inter(
                  fontSize: 12.sp,
                  color: AppColors.subtleText,
                  height: 1.4,
                ),
              ),

              SizedBox(height: 40.h),

              // Save Action Button
              AppPrimaryButton(
                label: 'Save',
                onPressed: () => Navigator.of(context).pop(),
              ),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hintText,
    bool obscureText = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.inputFillColor,
        borderRadius: AppRadius.border16,
        border: Border.all(color: AppColors.inputBorderColor),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        style: GoogleFonts.inter(
          fontSize: 14.sp,
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyles.font14LightGrayRegular,
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildPhoneInputField({
    required TextEditingController controller,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.inputFillColor,
        borderRadius: AppRadius.border16,
        border: Border.all(color: AppColors.inputBorderColor),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      child: Row(
        children: [
          Row(
            children: [
              Text('🇬🇧', style: TextStyle(fontSize: 18.sp)),
              SizedBox(width: 4.w),
              Icon(
                CupertinoIcons.chevron_down,
                size: 12.r,
                color: AppColors.textPrimary,
              ),
            ],
          ),
          SizedBox(width: 12.w),
          Container(
            width: 1,
            height: 20.h,
            color: AppColors.inputBorderColor,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: TextField(
              controller: controller,
              style: GoogleFonts.inter(
                fontSize: 14.sp,
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
