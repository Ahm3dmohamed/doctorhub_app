import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/core/widgets/app_back_button.dart';
import 'package:doctorhub_app/features/notification/data/models/notification_model.dart';
import 'package:doctorhub_app/features/notification/data/notification_mock_data.dart';
import 'package:doctorhub_app/features/notification/presentation/widgets/notification_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Full-page notification list grouped into Today / Yesterday sections.
class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  late final List<NotificationModel> _today;
  late final List<NotificationModel> _yesterday;

  @override
  void initState() {
    super.initState();
    _today = NotificationMockData.todayNotifications;
    _yesterday = NotificationMockData.yesterdayNotifications;
  }

  void _markAllAsRead() {
    setState(() {
      for (final item in [..._today, ..._yesterday]) {
        item.isRead = true;
      }
    });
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
          'Notification',
          style: TextStyles.font24BlackBold.copyWith(fontSize: 18.sp),
        ),
        centerTitle: true,
        actions: [
          GestureDetector(
            onTap: _markAllAsRead,
            child: Padding(
              padding: EdgeInsets.only(right: 16.w),
              child: Center(
                child: Text(
                  'Mark all as read',
                  style: GoogleFonts.inter(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
        children: [
          _SectionGroup(title: 'Today', items: _today),
          SizedBox(height: AppSpacing.s24),
          _SectionGroup(title: 'Yesterday', items: _yesterday),
          SizedBox(height: AppSpacing.s24),
        ],
      ),
    );
  }
}

class _SectionGroup extends StatelessWidget {
  final String title;
  final List<NotificationModel> items;

  const _SectionGroup({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 15.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: AppSpacing.s12),
        ...items.map((item) => NotificationCard(item: item)),
      ],
    );
  }
}
