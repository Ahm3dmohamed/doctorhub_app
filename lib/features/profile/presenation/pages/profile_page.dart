import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/features/profile/presenation/cubit/profile_cubit.dart';
import 'package:doctorhub_app/features/profile/presenation/cubit/profile_state.dart';
import 'package:doctorhub_app/features/profile/presenation/widgets/profile_avatar_badge.dart';
import 'package:doctorhub_app/features/profile/presenation/widgets/profile_header_banner.dart';
import 'package:doctorhub_app/features/profile/presenation/widgets/profile_menu_item_tile.dart';
import 'package:doctorhub_app/features/profile/presenation/widgets/profile_tab_switch.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Main Profile screen displaying user profile details, tab switchers,
/// and quick navigation menu options.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileCubit(),
      child: const _ProfileView(),
    );
  }
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          final user = (state is ProfileLoadedState) ? state.user : null;
          final activeTab = (state is ProfileLoadedState) ? state.activeTab : 0;

          return Stack(
            children: [
              // 1. Blue Top Banner Header
              const ProfileHeaderBanner(),

              // 2. Curved White Card Overlay
              Positioned.fill(
                top: 140.h,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.scaffoldBackgroundColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32.r),
                      topRight: Radius.circular(32.r),
                    ),
                  ),
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.only(
                      top: 60.h,
                      left: 24.w,
                      right: 24.w,
                      bottom: 24.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // User Name
                        Text(
                          user?.name ?? 'Omar Ahmed',
                          style: GoogleFonts.inter(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 4.h),

                        // User Email
                        Text(
                          user?.email ?? 'omarahmed14@gmail.com',
                          style: GoogleFonts.inter(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.subtleText,
                          ),
                        ),
                        SizedBox(height: 24.h),

                        // Segmented Tab Switcher (My Appointment / Medical records)
                        ProfileTabSwitch(
                          activeTab: activeTab,
                          onTabChanged: (index) {
                            context.read<ProfileCubit>().changeTab(index);
                          },
                        ),
                        SizedBox(height: 24.h),

                        // Profile Menu Option 1: Personal Information
                        ProfileMenuItemTile(
                          icon: CupertinoIcons.person_crop_square,
                          title: 'Personal Information',
                          iconBgColor: const Color(0xFFEBF3FF),
                          iconColor: AppColors.primaryColor,
                          onTap: () => Navigator.pushNamed(
                            context,
                            Routes.personalInformation,
                          ),
                        ),
                        const _ItemDivider(),

                        // Profile Menu Option 2: My Test & Diagnostic
                        ProfileMenuItemTile(
                          icon: CupertinoIcons.chat_bubble_text,
                          title: 'My Test & Diagnostic',
                          iconBgColor: const Color(0xFFE8F8EE),
                          iconColor: const Color(0xFF34C759),
                          onTap: () => Navigator.pushNamed(
                            context,
                            Routes.medicalRecord,
                          ),
                        ),
                        const _ItemDivider(),

                        // Profile Menu Option 3: Payment
                        ProfileMenuItemTile(
                          icon: CupertinoIcons.creditcard,
                          title: 'Payment',
                          iconBgColor: const Color(0xFFFFECEE),
                          iconColor: const Color(0xFFFF4D4F),
                          onTap: () => Navigator.pushNamed(
                            context,
                            Routes.payment,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // 3. Floating Centered Avatar Badge over Header
              Positioned(
                top: 85.h,
                left: 0,
                right: 0,
                child: Center(
                  child: ProfileAvatarBadge(
                    avatarPath: user?.avatarPath ?? '',
                    onEditTap: () => Navigator.pushNamed(
                      context,
                      Routes.personalInformation,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ItemDivider extends StatelessWidget {
  const _ItemDivider();

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      thickness: 1,
      color: AppColors.inputBorderColor.withValues(alpha: 0.5),
    );
  }
}
