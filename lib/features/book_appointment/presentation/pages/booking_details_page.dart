import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/core/widgets/app_back_button.dart';
import 'package:doctorhub_app/core/widgets/app_primary_button.dart';
import 'package:doctorhub_app/features/book_appointment/data/models/booking_appointment_model.dart';
import 'package:doctorhub_app/features/book_appointment/presentation/widgets/give_rate_bottom_sheet.dart';
import 'package:doctorhub_app/features/home/presentation/widgets/doctor_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Screen displaying confirmed appointment details with success banner
/// and action to give feedback rate.
class BookingDetailsPage extends StatelessWidget {
  final BookingAppointmentModel? booking;

  const BookingDetailsPage({super.key, this.booking});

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
          'Details',
          style: TextStyles.font24BlackBold.copyWith(fontSize: 18.sp),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            SizedBox(height: AppSpacing.s12),

            // ── Green Checkmark Badge ─────────────────────────────────────
            Container(
              width: 72.r,
              height: 72.r,
              decoration: const BoxDecoration(
                color: Color(0xFF22C55E),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.check_rounded, color: Colors.white, size: 44.r),
            ),
            SizedBox(height: AppSpacing.s16),

            Text(
              'Booking Confirmed',
              style: GoogleFonts.inter(
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: AppSpacing.s32),

            // ── Booking Information Section ──────────────────────────────
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Booking Information',
                style: GoogleFonts.inter(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            SizedBox(height: AppSpacing.s14),

            _buildInfoTile(
              icon: CupertinoIcons.calendar,
              iconBg: const Color(0xFFE8F3FF),
              iconColor: AppColors.primaryColor,
              title: 'Date & Time',
              subtitle:
                  booking?.selectedDate != null && booking?.selectedTime != null
                  ? '${booking!.selectedDate}\n${booking!.selectedTime}'
                  : 'Wednesday, 08 May 2023\n08.30 AM',
            ),
            SizedBox(height: AppSpacing.s12),

            _buildInfoTile(
              icon: CupertinoIcons.person_2_fill,
              iconBg: const Color(0xFFE8FDF0),
              iconColor: const Color(0xFF22C55E),
              title: 'Appointment Type',
              subtitle: booking?.appointmentTypeTitle ?? 'In Person',
              trailing: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primaryColor,
                  side: const BorderSide(color: AppColors.primaryColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                ),
                child: Text(
                  'Get Location',
                  style: GoogleFonts.inter(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            SizedBox(height: AppSpacing.s28),

            // ── Doctor Information Section ───────────────────────────────
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Doctor Information',
                style: GoogleFonts.inter(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            SizedBox(height: AppSpacing.s14),
            if (booking != null) DoctorCard(doctor: booking!.doctor),
            SizedBox(height: AppSpacing.s32),
          ],
        ),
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
            label: 'Done',
            onPressed: () {
              GiveRateBottomSheet.show(
                context,
                onSubmitted: () {
                  Navigator.of(
                    context,
                  ).pushNamedAndRemoveUntil(Routes.home, (route) => false);
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String subtitle,
    Widget? trailing,
  }) {
    return Row(
      children: [
        Container(
          width: 42.r,
          height: 42.r,
          decoration: BoxDecoration(
            color: iconBg,
            borderRadius: AppRadius.border12,
          ),
          child: Icon(icon, color: iconColor, size: 20.r),
        ),
        SizedBox(width: AppSpacing.s12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                subtitle,
                style: GoogleFonts.inter(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.subtleText,
                ),
              ),
            ],
          ),
        ),
        if (trailing != null) trailing,
      ],
    );
  }
}
