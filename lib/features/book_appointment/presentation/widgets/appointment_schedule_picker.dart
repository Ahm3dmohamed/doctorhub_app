import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/features/book_appointment/data/book_appointment_mock_data.dart';
import 'package:doctorhub_app/features/book_appointment/data/models/booking_appointment_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Reusable appointment scheduling picker — renders:
///  • Date carousel
///  • Available time slots grid
///  • Appointment type selector
///
/// Completely decoupled from any Cubit or State class.
/// Pass selected values and callbacks; the caller owns state.
class AppointmentSchedulePicker extends StatelessWidget {
  const AppointmentSchedulePicker({
    super.key,
    required this.selectedDateNum,
    required this.selectedTimeSlot,
    required this.selectedAppointmentType,
    required this.onDateSelected,
    required this.onTimeSelected,
    required this.onAppointmentTypeSelected,
  });

  final String selectedDateNum;
  final String selectedTimeSlot;
  final AppointmentType selectedAppointmentType;

  final void Function(String day, String dateNum) onDateSelected;
  final void Function(String timeSlot) onTimeSelected;
  final void Function(AppointmentType type) onAppointmentTypeSelected;

  // ── Appointment type definitions ─────────────────────────────────────────
  static const List<_AppointmentTypeConfig> _appointmentTypes = [
    _AppointmentTypeConfig(
      type: AppointmentType.inPerson,
      title: 'In Person',
      icon: CupertinoIcons.person_2_fill,
      iconBg: Color(0xFFE8F3FF),
      iconColor: Color(0xFF247CFF), // AppColors.primaryColor
    ),
    _AppointmentTypeConfig(
      type: AppointmentType.videoCall,
      title: 'Video Call',
      icon: CupertinoIcons.video_camera_solid,
      iconBg: Color(0xFFE8FDF0),
      iconColor: Color(0xFF22C55E),
    ),
    _AppointmentTypeConfig(
      type: AppointmentType.phoneCall,
      title: 'Phone Call',
      icon: CupertinoIcons.phone_fill,
      iconBg: Color(0xFFFFF2F2),
      iconColor: Color(0xFFFF4D4F),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Select Date Header ────────────────────────────────────────────
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Select Date',
              style: GoogleFonts.inter(
                fontSize: 15.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: Text('Set Manual', style: TextStyles.font13BlueSemiBold),
            ),
          ],
        ),
        SizedBox(height: AppSpacing.s12),

        // ── Date Carousel ─────────────────────────────────────────────────
        _DateCarousel(
          dates: BookAppointmentMockData.dates,
          selectedDateNum: selectedDateNum,
          onDateSelected: onDateSelected,
        ),
        SizedBox(height: AppSpacing.s24),

        // ── Available Time ────────────────────────────────────────────────
        Text(
          'Available time',
          style: GoogleFonts.inter(
            fontSize: 15.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: AppSpacing.s12),

        _TimeSlotGrid(
          slots: BookAppointmentMockData.timeSlots,
          selectedSlot: selectedTimeSlot,
          onSlotSelected: onTimeSelected,
        ),
        SizedBox(height: AppSpacing.s24),

        // ── Appointment Type ──────────────────────────────────────────────
        Text(
          'Appointment Type',
          style: GoogleFonts.inter(
            fontSize: 15.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: AppSpacing.s12),

        ..._appointmentTypes.map(
          (cfg) => Padding(
            padding: EdgeInsets.only(bottom: AppSpacing.s10),
            child: _AppointmentTypeTile(
              config: cfg,
              isSelected: cfg.type == selectedAppointmentType,
              onTap: () => onAppointmentTypeSelected(cfg.type),
            ),
          ),
        ),
      ],
    );
  }
}

// ── Private sub-widgets ───────────────────────────────────────────────────────

class _DateCarousel extends StatelessWidget {
  const _DateCarousel({
    required this.dates,
    required this.selectedDateNum,
    required this.onDateSelected,
  });

  final List<Map<String, String>> dates;
  final String selectedDateNum;
  final void Function(String day, String dateNum) onDateSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          CupertinoIcons.chevron_left,
          size: 18.r,
          color: AppColors.subtleText,
        ),
        SizedBox(width: 4.w),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: dates.map((d) {
                final isSelected = selectedDateNum == d['date'];
                return Padding(
                  padding: EdgeInsets.only(right: 10.w),
                  child: GestureDetector(
                    onTap: () => onDateSelected(d['day']!, d['date']!),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 52.w,
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primaryColor
                            : AppColors.inputFillColor,
                        borderRadius: AppRadius.border16,
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primaryColor
                              : AppColors.inputBorderColor,
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            d['day']!,
                            style: GoogleFonts.inter(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.subtleText,
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            d['date']!,
                            style: GoogleFonts.inter(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w700,
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        SizedBox(width: 4.w),
        Icon(
          CupertinoIcons.chevron_right,
          size: 18.r,
          color: AppColors.subtleText,
        ),
      ],
    );
  }
}

class _TimeSlotGrid extends StatelessWidget {
  const _TimeSlotGrid({
    required this.slots,
    required this.selectedSlot,
    required this.onSlotSelected,
  });

  final List<String> slots;
  final String selectedSlot;
  final ValueChanged<String> onSlotSelected;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: slots.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10.h,
        crossAxisSpacing: 12.w,
        childAspectRatio: 3.2,
      ),
      itemBuilder: (_, index) {
        final slot = slots[index];
        final isSelected = selectedSlot == slot;

        return GestureDetector(
          onTap: () => onSlotSelected(slot),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primaryColor
                  : AppColors.inputFillColor,
              borderRadius: AppRadius.border16,
              border: Border.all(
                color: isSelected
                    ? AppColors.primaryColor
                    : AppColors.inputBorderColor,
              ),
            ),
            child: Text(
              slot,
              style: GoogleFonts.inter(
                fontSize: 13.sp,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? Colors.white : AppColors.subtleText,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _AppointmentTypeTile extends StatelessWidget {
  const _AppointmentTypeTile({
    required this.config,
    required this.isSelected,
    required this.onTap,
  });

  final _AppointmentTypeConfig config;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: AppColors.scaffoldBackgroundColor,
          borderRadius: AppRadius.border16,
          border: Border.all(
            color: isSelected
                ? AppColors.primaryColor
                : AppColors.inputBorderColor,
            width: isSelected ? 1.5 : 1.0,
          ),
        ),
        child: Row(
          children: [
            // Icon badge
            Container(
              width: 38.r,
              height: 38.r,
              decoration: BoxDecoration(
                color: config.iconBg,
                shape: BoxShape.circle,
              ),
              child: Icon(config.icon, color: config.iconColor, size: 18.r),
            ),
            SizedBox(width: AppSpacing.s12),

            // Label
            Expanded(
              child: Text(
                config.title,
                style: GoogleFonts.inter(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ),

            // Radio dot
            _RadioDot(isSelected: isSelected),
          ],
        ),
      ),
    );
  }
}

class _RadioDot extends StatelessWidget {
  const _RadioDot({required this.isSelected});

  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20.r,
      height: 20.r,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected
              ? AppColors.primaryColor
              : AppColors.inputBorderColor,
          width: isSelected ? 6.r : 1.5.r,
        ),
      ),
    );
  }
}

/// Value object — compile-time constant config for each appointment type tile.
class _AppointmentTypeConfig {
  const _AppointmentTypeConfig({
    required this.type,
    required this.title,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
  });

  final AppointmentType type;
  final String title;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
}
