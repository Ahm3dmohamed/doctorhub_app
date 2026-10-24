import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Segmented tab pill switcher used on the Profile screen.
///
/// Toggles between active index 0 ("My Appointment") and 1 ("Medical records").
class ProfileTabSwitch extends StatelessWidget {
  const ProfileTabSwitch({
    super.key,
    required this.activeTab,
    required this.onTabChanged,
    this.tabLabels = const ['My Appointment', 'Medical records'],
  });

  final int activeTab;
  final ValueChanged<int> onTabChanged;
  final List<String> tabLabels;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.r),
      decoration: BoxDecoration(
        color: AppColors.inputFillColor,
        borderRadius: AppRadius.border16,
      ),
      child: Row(
        children: List.generate(tabLabels.length, (index) {
          final isSelected = activeTab == index;
          return Expanded(
            child: GestureDetector(
              onTap: () => onTabChanged(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.symmetric(vertical: 12.h),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : Colors.transparent,
                  borderRadius: AppRadius.border12,
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.04),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : [],
                ),
                child: Center(
                  child: Text(
                    tabLabels[index],
                    style: GoogleFonts.inter(
                      fontSize: 13.sp,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w400,
                      color: isSelected
                          ? AppColors.textPrimary
                          : AppColors.subtleText,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
