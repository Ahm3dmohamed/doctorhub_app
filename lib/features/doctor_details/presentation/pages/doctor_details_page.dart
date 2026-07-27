import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/core/widgets/app_back_button.dart';
import 'package:doctorhub_app/core/widgets/app_primary_button.dart';
import 'package:doctorhub_app/features/doctor_details/presentation/cubit/doctor_details_cubit.dart';
import 'package:doctorhub_app/features/doctor_details/presentation/cubit/doctor_details_state.dart';
import 'package:doctorhub_app/features/doctor_details/presentation/widgets/doctor_about_tab_content.dart';
import 'package:doctorhub_app/features/doctor_details/presentation/widgets/doctor_details_header_card.dart';
import 'package:doctorhub_app/features/doctor_details/presentation/widgets/doctor_details_tab_bar.dart';
import 'package:doctorhub_app/features/doctor_details/presentation/widgets/doctor_location_tab_content.dart';
import 'package:doctorhub_app/features/doctor_details/presentation/widgets/doctor_reviews_tab_content.dart';
import 'package:doctorhub_app/features/home/data/models/doctor_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Doctor Details Page hosting 3 tab views: About, Location, and Reviews.
class DoctorDetailsPage extends StatelessWidget {
  final DoctorModel? doctor;

  const DoctorDetailsPage({super.key, this.doctor});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<DoctorDetailsCubit>(
      create: (_) => DoctorDetailsCubit(initialDoctor: doctor),
      child: const _DoctorDetailsView(),
    );
  }
}

class _DoctorDetailsView extends StatelessWidget {
  const _DoctorDetailsView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DoctorDetailsCubit, DoctorDetailsState>(
      builder: (context, state) {
        final cubit = context.read<DoctorDetailsCubit>();
        final details = state.details;
        final doctor = details.doctor;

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
              doctor.name,
              style: TextStyles.font24BlackBold.copyWith(fontSize: 18.sp),
            ),
            centerTitle: true,
            actions: [
              Padding(
                padding: EdgeInsets.only(right: 16.w),
                child: Icon(
                  CupertinoIcons.ellipsis,
                  color: AppColors.textPrimary,
                  size: 22.r,
                ),
              ),
            ],
          ),
          body: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                child: DoctorDetailsHeaderCard(
                  doctor: doctor,
                  onChatPressed: () {
                    Navigator.of(context).pushNamed(Routes.inbox);
                  },
                ),
              ),
              DoctorDetailsTabBar(
                selectedIndex: state.selectedTabIndex,
                onTabChanged: cubit.changeTab,
              ),
              Expanded(
                child: IndexedStack(
                  index: state.selectedTabIndex,
                  children: [
                    DoctorAboutTabContent(details: details),
                    DoctorLocationTabContent(details: details),
                    DoctorReviewsTabContent(details: details),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: Container(
            padding: EdgeInsets.fromLTRB(24.w, 12.h, 24.w, 24.h),
            decoration: BoxDecoration(
              color: AppColors.scaffoldBackgroundColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: SafeArea(
              child: AppPrimaryButton(
                label: 'Make An Appointment',
                onPressed: () {
                  Navigator.of(context).pushNamed(
                    Routes.bookAppointment,
                    arguments: doctor,
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
