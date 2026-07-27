import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/features/my_appointment/presentation/cubit/my_appointment_cubit.dart';
import 'package:doctorhub_app/features/my_appointment/presentation/cubit/my_appointment_state.dart';
import 'package:doctorhub_app/features/my_appointment/presentation/widgets/my_appointment_tab_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Tab bar page showing a user's appointments split by status:
/// Upcoming | Completed | Cancelled.
class MyAppointmentPage extends StatelessWidget {
  const MyAppointmentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<MyAppointmentCubit>(
      create: (_) => MyAppointmentCubit(),
      child: const _MyAppointmentView(),
    );
  }
}

class _MyAppointmentView extends StatelessWidget {
  const _MyAppointmentView();

  static const List<String> _tabLabels = [
    'Upcoming',
    'Completed',
    'Cancelled',
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyAppointmentCubit, MyAppointmentState>(
      builder: (context, state) {
        return DefaultTabController(
          length: _tabLabels.length,
          initialIndex: state.selectedTabIndex,
          child: Scaffold(
            backgroundColor: AppColors.scaffoldBackgroundColor,
            appBar: AppBar(
              backgroundColor: AppColors.scaffoldBackgroundColor,
              elevation: 0,
              scrolledUnderElevation: 0,
              leading: Padding(
                padding: const EdgeInsets.all(8.0),
                child: _BackButton(),
              ),
              title: Text(
                'My Appointment',
                style: TextStyles.font24BlackBold.copyWith(fontSize: 18.sp),
              ),
              centerTitle: true,
              actions: [
                Padding(
                  padding: EdgeInsets.only(right: 16.w),
                  child: Icon(
                    CupertinoIcons.search,
                    color: AppColors.textPrimary,
                    size: 24.r,
                  ),
                ),
              ],
              bottom: PreferredSize(
                preferredSize: Size.fromHeight(48.h),
                child: _AppointmentTabBar(
                  labels: _tabLabels,
                  selectedIndex: state.selectedTabIndex,
                  onTabChanged: (i) =>
                      context.read<MyAppointmentCubit>().selectTab(i),
                ),
              ),
            ),
            body: TabBarView(
              physics: const BouncingScrollPhysics(),
              children: [
                MyAppointmentTabView(appointments: state.upcomingList),
                MyAppointmentTabView(appointments: state.completedList),
                MyAppointmentTabView(appointments: state.cancelledList),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ── Private Widgets ───────────────────────────────────────────────────────────

class _BackButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).maybePop(),
      child: Container(
        width: 36.r,
        height: 36.r,
        decoration: BoxDecoration(
          color: AppColors.inputFillColor,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.inputBorderColor),
        ),
        child: Icon(
          CupertinoIcons.chevron_left,
          size: 18.r,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}

class _AppointmentTabBar extends StatelessWidget {
  const _AppointmentTabBar({
    required this.labels,
    required this.selectedIndex,
    required this.onTabChanged,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onTabChanged;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: TabBar(
        onTap: onTabChanged,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        labelStyle: TextStyles.font13BlueSemiBold.copyWith(fontSize: 14.sp),
        unselectedLabelStyle: TextStyles.font13GrayRegular.copyWith(
          fontSize: 14.sp,
        ),
        labelColor: AppColors.primaryColor,
        unselectedLabelColor: AppColors.subtleText,
        indicatorColor: AppColors.primaryColor,
        indicatorSize: TabBarIndicatorSize.label,
        indicatorWeight: 2.5,
        dividerColor: AppColors.inputBorderColor,
        tabs: labels.map((l) => Tab(text: l)).toList(),
      ),
    );
  }
}
