import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/features/my_appointment/data/models/my_appointment_model.dart';
import 'package:doctorhub_app/features/my_appointment/presentation/cubit/my_appointment_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Displays a single appointment item. Adapts its action row to [AppointmentStatus]:
/// - Upcoming  → Cancel Appointment + Reschedule buttons
/// - Completed → "Appointment done" badge + rating stars
/// - Cancelled → "Appointment cancelled" badge + three-dot menu
class MyAppointmentCard extends StatelessWidget {
  const MyAppointmentCard({super.key, required this.appointment});

  final MyAppointmentModel appointment;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.s16),
      decoration: BoxDecoration(
        color: AppColors.scaffoldBackgroundColor,
        borderRadius: AppRadius.border16,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Status Badge ──────────────────────────────────────────────────
          _AppointmentStatusBadge(status: appointment.status),
          SizedBox(height: AppSpacing.s12),

          // ── Doctor Row ────────────────────────────────────────────────────
          _DoctorInfoRow(appointment: appointment),
          SizedBox(height: AppSpacing.s14),

          // ── Action Row ────────────────────────────────────────────────────
          _AppointmentActionRow(appointment: appointment),
        ],
      ),
    );
  }
}

// ── Private sub-widgets ───────────────────────────────────────────────────────

class _AppointmentStatusBadge extends StatelessWidget {
  const _AppointmentStatusBadge({required this.status});

  final AppointmentStatus status;

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (status) {
      AppointmentStatus.upcoming => ('Upcoming', AppColors.primaryColor),
      AppointmentStatus.completed => ('Appointment done', const Color(0xFF22C55E)),
      AppointmentStatus.cancelled => ('Appointment cancelled', const Color(0xFFFF4D4F)),
    };

    return Text(
      label,
      style: GoogleFonts.inter(
        fontSize: 12.sp,
        fontWeight: FontWeight.w600,
        color: color,
      ),
    );
  }
}

class _DoctorInfoRow extends StatelessWidget {
  const _DoctorInfoRow({required this.appointment});

  final MyAppointmentModel appointment;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Doctor Avatar
        ClipRRect(
          borderRadius: AppRadius.border12,
          child: Image.asset(
            appointment.doctor.imagePath,
            width: 64.r,
            height: 64.r,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(width: AppSpacing.s12),

        // Doctor Name + Specialty + Date
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                appointment.doctor.name,
                style: TextStyles.font14DarkBlueMedium.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 15.sp,
                ),
              ),
              SizedBox(height: AppSpacing.s4),
              Text(
                appointment.doctor.speciality,
                style: TextStyles.font12GrayRegular.copyWith(
                  color: AppColors.subtleText,
                ),
              ),
              SizedBox(height: AppSpacing.s6),
              Row(
                children: [
                  Icon(
                    CupertinoIcons.calendar,
                    size: 13.r,
                    color: AppColors.subtleText,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    '${appointment.date}  |  ${appointment.time}',
                    style: TextStyles.font12GrayRegular.copyWith(
                      color: AppColors.subtleText,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Three-dot menu (non-upcoming)
        if (appointment.status != AppointmentStatus.upcoming)
          Icon(
            CupertinoIcons.ellipsis_vertical,
            size: 18.r,
            color: AppColors.subtleText,
          ),

        // Chat icon (upcoming only)
        if (appointment.status == AppointmentStatus.upcoming)
          Icon(
            CupertinoIcons.chat_bubble_text,
            size: 20.r,
            color: AppColors.subtleText,
          ),
      ],
    );
  }
}

class _AppointmentActionRow extends StatelessWidget {
  const _AppointmentActionRow({required this.appointment});

  final MyAppointmentModel appointment;

  @override
  Widget build(BuildContext context) {
    return switch (appointment.status) {
      AppointmentStatus.upcoming => _UpcomingActions(appointment: appointment),
      AppointmentStatus.completed => _CompletedActions(appointment: appointment),
      AppointmentStatus.cancelled => _CancelledActions(appointment: appointment),
    };
  }
}

// ── Upcoming Actions: Cancel + Reschedule ─────────────────────────────────────

class _UpcomingActions extends StatelessWidget {
  const _UpcomingActions({required this.appointment});

  final MyAppointmentModel appointment;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _OutlinedActionButton(
            label: 'Cancel Appointment',
            color: AppColors.primaryColor,
            onPressed: () => _showCancelDialog(context),
          ),
        ),
        SizedBox(width: AppSpacing.s10),
        Expanded(
          child: _FilledActionButton(
            label: 'Reschedule',
            onPressed: () => Navigator.of(context).pushNamed(
              Routes.rescheduleAppointment,
              arguments: appointment,
            ),
          ),
        ),
      ],
    );
  }

  void _showCancelDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: AppRadius.border16),
        title: Text(
          'Cancel Appointment',
          style: GoogleFonts.inter(
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        content: Text(
          'Are you sure you want to cancel this appointment?',
          style: GoogleFonts.inter(color: AppColors.subtleText),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(
              'No',
              style: GoogleFonts.inter(color: AppColors.subtleText),
            ),
          ),
          TextButton(
            onPressed: () {
              context.read<MyAppointmentCubit>().cancelAppointment(appointment.id);
              Navigator.of(ctx).pop();
            },
            child: Text(
              'Yes, Cancel',
              style: GoogleFonts.inter(color: const Color(0xFFFF4D4F)),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Completed Actions: rating stars ──────────────────────────────────────────

class _CompletedActions extends StatelessWidget {
  const _CompletedActions({required this.appointment});

  final MyAppointmentModel appointment;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        5,
        (i) => Padding(
          padding: EdgeInsets.only(right: 3.w),
          child: Icon(
            Icons.star_rounded,
            size: 20.r,
            color: i < appointment.doctor.rating.floor()
                ? const Color(0xFFFFC107)
                : AppColors.inputBorderColor,
          ),
        ),
      ),
    );
  }
}

// ── Cancelled Actions: placeholder row ───────────────────────────────────────

class _CancelledActions extends StatelessWidget {
  const _CancelledActions({required this.appointment});

  final MyAppointmentModel appointment;

  @override
  Widget build(BuildContext context) {
    return Text(
      'Appointment cancelled',
      style: GoogleFonts.inter(
        fontSize: 12.sp,
        fontWeight: FontWeight.w500,
        color: const Color(0xFFFF4D4F),
      ),
    );
  }
}

// ── Shared Button Primitives ──────────────────────────────────────────────────

class _OutlinedActionButton extends StatelessWidget {
  const _OutlinedActionButton({
    required this.label,
    required this.color,
    required this.onPressed,
  });

  final String label;
  final Color color;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40.h,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: color,
          side: BorderSide(color: color),
          shape: RoundedRectangleBorder(borderRadius: AppRadius.border12),
          padding: EdgeInsets.symmetric(horizontal: 8.w),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 11.sp,
            fontWeight: FontWeight.w600,
            color: color,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}

class _FilledActionButton extends StatelessWidget {
  const _FilledActionButton({
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40.h,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: AppRadius.border12),
          padding: EdgeInsets.symmetric(horizontal: 8.w),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 11.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
