import 'package:doctorhub_app/core/di/injection_container.dart';
import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/core/widgets/app_back_button.dart';
import 'package:doctorhub_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:doctorhub_app/features/profile/presenation/widgets/settings_item_tile.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Settings navigation screen providing access to Notifications, FAQ,
/// Security, Language preferences, and Logout.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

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
          'Setting',
          style: TextStyles.font24BlackBold.copyWith(fontSize: 18.sp),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          physics: const BouncingScrollPhysics(),
          children: [
            SettingsItemTile(
              icon: CupertinoIcons.bell,
              title: 'Notification',
              onTap: () =>
                  Navigator.pushNamed(context, Routes.notificationSettings),
            ),
            const _ItemDivider(),
            SettingsItemTile(
              icon: CupertinoIcons.chat_bubble_text,
              title: 'FAQ',
              onTap: () => Navigator.pushNamed(context, Routes.faq),
            ),
            const _ItemDivider(),
            SettingsItemTile(
              icon: CupertinoIcons.lock,
              title: 'Security',
              onTap: () =>
                  Navigator.pushNamed(context, Routes.securitySettings),
            ),
            const _ItemDivider(),
            SettingsItemTile(
              icon: CupertinoIcons.textformat_size,
              title: 'Language',
              onTap: () {},
            ),
            const _ItemDivider(),
            SettingsItemTile(
              icon: Icons.logout_rounded,
              title: 'Logout',
              isDestructive: true,
              onTap: () {
                showCupertinoDialog(
                  context: context,
                  builder: (context) => CupertinoAlertDialog(
                    title: Text('Logout'),
                    content: Text('Are you sure you want to logout?'),
                    actions: [
                      CupertinoDialogAction(
                        child: Text('Cancel'),
                        onPressed: () => Navigator.pop(context),
                      ),
                      CupertinoDialogAction(
                        child: const Text('Logout'),
                        onPressed: () async {
                          Navigator.pop(context);
                          if (sl.isRegistered<AuthSessionCubit>()) {
                            await sl<AuthSessionCubit>().signOut();
                          } else if (sl.isRegistered<AuthRepository>()) {
                            await sl<AuthRepository>().signOut();
                          }
                          if (context.mounted) {
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              Routes.login,
                              (route) => false,
                            );
                          }
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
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
