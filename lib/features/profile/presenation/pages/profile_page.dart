import 'package:doctorhub_app/core/di/injection_container.dart';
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

/// Main Profile screen displaying user profile details,
/// segmented tabs and profile menu items.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          sl.isRegistered<ProfileCubit>() ? sl<ProfileCubit>() : ProfileCubit(),
      child: const _ProfileView(),
    );
  }
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        top: false,
        child: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            final user = state is ProfileLoadedState ? state.user : null;
            final activeTab = state is ProfileLoadedState ? state.activeTab : 0;

            return Column(
              children: [
                const ProfileHeaderBanner(),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      height: MediaQuery.of(context).size.height * 0.65,

                      decoration: BoxDecoration(
                        color: AppColors.scaffoldBackgroundColor,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(32.r),
                          topRight: Radius.circular(32.r),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(height: 50.h),
                          Text(
                            user?.name ?? "Ahmed Hamada",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),

                          SizedBox(height: 4.h),

                          /// Email
                          Text(
                            user?.email ?? 'ahmedhamada23@gmail.com',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.subtleText,
                            ),
                          ),

                          SizedBox(height: 24.h),

                          /// Tabs
                          ProfileTabSwitch(
                            activeTab: activeTab,
                            onTabChanged: (index) {
                              context.read<ProfileCubit>().changeTab(index);
                            },
                          ),

                          SizedBox(height: 24.h),

                          /// Personal Information
                          ProfileMenuItemTile(
                            icon: CupertinoIcons.person_crop_square,
                            title: 'Personal Information',
                            iconBgColor: const Color(0xFFEBF3FF),
                            iconColor: AppColors.primaryColor,
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                Routes.personalInformation,
                              );
                            },
                          ),

                          const _ItemDivider(),

                          /// Medical Record
                          ProfileMenuItemTile(
                            icon: CupertinoIcons.chat_bubble_text,
                            title: 'My Test & Diagnostic',
                            iconBgColor: const Color(0xFFE8F8EE),
                            iconColor: const Color(0xFF34C759),
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                Routes.medicalRecord,
                              );
                            },
                          ),

                          const _ItemDivider(),

                          /// Payment
                          ProfileMenuItemTile(
                            icon: CupertinoIcons.creditcard,
                            title: 'Payment',
                            iconBgColor: const Color(0xFFFFECEE),
                            iconColor: const Color(0xFFFF4D4F),
                            onTap: () {
                              Navigator.pushNamed(context, Routes.payment);
                            },
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: -50.h,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: ProfileAvatarBadge(
                          avatarPath: user?.avatarPath ?? '',
                          onEditTap: () {
                            Navigator.pushNamed(
                              context,
                              Routes.personalInformation,
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),

                /// Floating Avatar
              ],
            );
          },
        ),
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
