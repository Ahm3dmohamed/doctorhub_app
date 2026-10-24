import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/features/book_appointment/presentation/cubit/book_appointment_cubit.dart';
import 'package:doctorhub_app/features/book_appointment/presentation/cubit/book_appointment_state.dart';
import 'package:doctorhub_app/features/home/presentation/widgets/doctor_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Step 3 content: Booking Information, Doctor Information card,
/// Payment Information card, and cost summary (Subtotal, Tax, Total).
class SummaryStepContent extends StatelessWidget {
  final BookAppointmentState state;
  final BookAppointmentCubit cubit;

  const SummaryStepContent({
    super.key,
    required this.state,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    final booking = state.booking;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Booking Information ─────────────────────────────────────
          _buildSectionHeader('Booking Information'),
          SizedBox(height: AppSpacing.s12),
          _buildInfoRow(
            icon: CupertinoIcons.calendar,
            iconBg: const Color(0xFFE8F3FF),
            iconColor: AppColors.primaryColor,
            title: 'Date & Time',
            subtitle: '${booking.selectedDate}\n${booking.selectedTime}',
          ),
          SizedBox(height: AppSpacing.s10),
          _buildInfoRow(
            icon: CupertinoIcons.person_2_fill,
            iconBg: const Color(0xFFE8FDF0),
            iconColor: const Color(0xFF22C55E),
            title: 'Appointment Type',
            subtitle: booking.appointmentTypeTitle,
          ),
          SizedBox(height: AppSpacing.s24),

          // ── Doctor Information ──────────────────────────────────────
          _buildSectionHeader('Doctor Information'),
          SizedBox(height: AppSpacing.s12),
          DoctorCard(doctor: booking.doctor),
          SizedBox(height: AppSpacing.s24),

          // ── Payment Information ─────────────────────────────────────
          _buildSectionHeader('Payment Information'),
          SizedBox(height: AppSpacing.s12),
          Container(
            padding: EdgeInsets.all(14.r),
            decoration: BoxDecoration(
              color: AppColors.scaffoldBackgroundColor,
              borderRadius: AppRadius.border16,
              border: Border.all(color: AppColors.inputBorderColor),
            ),
            child: Row(
              children: [
                Container(
                  width: 40.r,
                  height: 40.r,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F3FF),
                    borderRadius: AppRadius.border12,
                  ),
                  child: Icon(
                    CupertinoIcons.creditcard_fill,
                    color: AppColors.primaryColor,
                    size: 20.r,
                  ),
                ),
                SizedBox(width: AppSpacing.s12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        booking.paymentMethod.title,
                        style: GoogleFonts.inter(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      if (booking.paymentMethod.subtitle != null) ...[
                        SizedBox(height: 4.h),
                        Text(
                          booking.paymentMethod.subtitle!,
                          style: GoogleFonts.inter(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.subtleText,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                OutlinedButton(
                  onPressed: () => cubit.goToStep(1),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primaryColor,
                    side: const BorderSide(color: AppColors.primaryColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 6.h,
                    ),
                  ),
                  child: Text(
                    'Change',
                    style: GoogleFonts.inter(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.s24),

          // ── Payment Info Breakdown ───────────────────────────────────
          _buildSectionHeader('Payment Info'),
          SizedBox(height: AppSpacing.s12),
          _buildCostRow('Subtotal', '\$${booking.subtotal.toStringAsFixed(0)}'),
          SizedBox(height: AppSpacing.s8),
          _buildCostRow('Tax', '\$${booking.tax.toStringAsFixed(0)}'),
          SizedBox(height: AppSpacing.s12),
          Divider(color: AppColors.inputBorderColor),
          SizedBox(height: AppSpacing.s12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Payment Total',
                style: GoogleFonts.inter(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                '\$${booking.total.toStringAsFixed(0)}',
                style: GoogleFonts.inter(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primaryColor,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.s32),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: GoogleFonts.inter(
        fontSize: 15.sp,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String subtitle,
  }) {
    return Row(
      children: [
        Container(
          width: 40.r,
          height: 40.r,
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
      ],
    );
  }

  Widget _buildCostRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 13.sp,
            fontWeight: FontWeight.w400,
            color: AppColors.subtleText,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
