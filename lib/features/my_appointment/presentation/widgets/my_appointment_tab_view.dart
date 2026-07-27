import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/features/my_appointment/data/models/my_appointment_model.dart';
import 'package:doctorhub_app/features/my_appointment/presentation/widgets/my_appointment_card.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// A scrollable list of [MyAppointmentCard] widgets for a given [appointments] list.
///
/// Displays an empty state illustration when the list is empty.
class MyAppointmentTabView extends StatelessWidget {
  const MyAppointmentTabView({super.key, required this.appointments});

  final List<MyAppointmentModel> appointments;

  @override
  Widget build(BuildContext context) {
    if (appointments.isEmpty) {
      return _EmptyAppointmentsView();
    }

    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
      physics: const BouncingScrollPhysics(),
      itemCount: appointments.length,
      separatorBuilder: (_, __) => SizedBox(height: AppSpacing.s16),
      itemBuilder: (_, index) =>
          MyAppointmentCard(appointment: appointments[index]),
    );
  }
}

class _EmptyAppointmentsView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.calendar_today_outlined,
            size: 72.r,
            color: AppColors.inputBorderColor,
          ),
          SizedBox(height: AppSpacing.s16),
          Text(
            'No appointments yet',
            style: GoogleFonts.inter(
              fontSize: 15.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.subtleText,
            ),
          ),
        ],
      ),
    );
  }
}
