import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/utils/extensions/navigation.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/forgot_password_cubit.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/app_text_field.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/auth_header.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/auth_primary_button.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/profile_avatar_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Screen 2: Fill Your Profile
class FillProfilePage extends StatefulWidget {
  const FillProfilePage({super.key});

  @override
  State<FillProfilePage> createState() => _FillProfilePageState();
}

class _FillProfilePageState extends State<FillProfilePage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _birthdayController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  bool _isMounted = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() => _isMounted = true);
      }
    });
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _birthdayController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ForgotPasswordCubit>(
      create: (_) => ForgotPasswordCubit(),
      child: Scaffold(
        backgroundColor: AppColors.scaffoldBackgroundColor,
        appBar: AppBar(
          backgroundColor: AppColors.scaffoldBackgroundColor,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(CupertinoIcons.back, color: AppColors.textPrimary),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: SafeArea(
          child: AnimatedOpacity(
            opacity: _isMounted ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOut,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: AppSpacing.outerPadding,
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const AuthHeader(
                      title: 'Fill Your Profile',
                      subtitle:
                          'Please take a few minutes to fill out your profile with as much detail as possible.',
                    ),
                    SizedBox(height: AppSpacing.s24),
                    const ProfileAvatarPicker(),
                    SizedBox(height: AppSpacing.s24),
                    AppTextField(
                      controller: _fullNameController,
                      hintText: 'Full Name',
                    ),
                    SizedBox(height: AppSpacing.s16),
                    AppTextField(
                      controller: _emailController,
                      hintText: 'Email',
                      keyboardType: TextInputType.emailAddress,
                    ),
                    SizedBox(height: AppSpacing.s16),
                    AppTextField(
                      controller: _birthdayController,
                      hintText: 'Birthday',
                      suffixIcon: const Icon(
                        CupertinoIcons.calendar,
                        color: AppColors.subtleText,
                        size: 20,
                      ),
                    ),
                    SizedBox(height: AppSpacing.s16),
                    AppTextField(
                      controller: _phoneController,
                      hintText: 'Your number',
                      keyboardType: TextInputType.phone,
                      prefixIcon: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '🇬🇧',
                              style: TextStyle(fontSize: 18.sp),
                            ),
                            SizedBox(width: 4.w),
                            Icon(
                              CupertinoIcons.chevron_down,
                              size: 14.sp,
                              color: AppColors.subtleText,
                            ),
                            SizedBox(width: 8.w),
                            Container(
                              width: 1,
                              height: 20.h,
                              color: AppColors.inputBorderColor,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: AppSpacing.s35),
                    AuthPrimaryButton(
                      label: 'Submit',
                      onPressed: () {
                        if (_formKey.currentState?.validate() ?? false) {
                          context.pushNamed(Routes.otpVerification);
                        }
                      },
                    ),
                    SizedBox(height: AppSpacing.s20),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
