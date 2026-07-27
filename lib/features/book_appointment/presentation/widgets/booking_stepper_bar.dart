import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// 3-step Progress Stepper matching the Book Appointment design system.
///
/// Indicates current step (Date & Time -> Payment -> Summary) with
/// animated step circles, connector lines, and responsive text labels.
class BookingStepperBar extends StatelessWidget {
  final int currentStep; // 0, 1, or 2

  const BookingStepperBar({super.key, required this.currentStep});

  static const List<String> _stepTitles = ['Date & Time', 'Payment', 'Summary'];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      child: Row(
        children: List.generate(_stepTitles.length, (index) {
          final isCompleted = currentStep > index;
          final isActive = currentStep == index;
          final isLast = index == _stepTitles.length - 1;

          return Expanded(
            child: Row(
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      width: 28.r,
                      height: 28.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isCompleted
                            ? const Color(0xFF22C55E) // Green for finished
                            : isActive
                                ? AppColors.primaryColor // Blue for active
                                : AppColors.inputBorderColor,
                      ),
                      child: Center(
                        child: isCompleted
                            ? Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 16.r,
                              )
                            : Text(
                                '${index + 1}',
                                style: GoogleFonts.inter(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w700,
                                  color: (isActive || isCompleted)
                                      ? Colors.white
                                      : AppColors.subtleText,
                                ),
                              ),
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      _stepTitles[index],
                      style: GoogleFonts.inter(
                        fontSize: 11.sp,
                        fontWeight:
                            (isActive || isCompleted) ? FontWeight.w600 : FontWeight.w400,
                        color: (isActive || isCompleted)
                            ? AppColors.textPrimary
                            : AppColors.subtleText,
                      ),
                    ),
                  ],
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      height: 2.h,
                      margin: EdgeInsets.symmetric(horizontal: 6.w),
                      color: isCompleted
                          ? const Color(0xFF22C55E)
                          : AppColors.inputBorderColor,
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
