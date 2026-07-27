import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/core/widgets/app_selectable_chip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class SortBottomSheet extends StatefulWidget {
  final String initialSpeciality;
  final int initialRating;
  final Function(String selectedSpeciality, int selectedRating) onApply;

  const SortBottomSheet({
    super.key,
    required this.initialSpeciality,
    required this.initialRating,
    required this.onApply,
  });

  static void show({
    required BuildContext context,
    required String initialSpeciality,
    required int initialRating,
    required Function(String selectedSpeciality, int selectedRating) onApply,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => SortBottomSheet(
        initialSpeciality: initialSpeciality,
        initialRating: initialRating,
        onApply: onApply,
      ),
    );
  }

  @override
  State<SortBottomSheet> createState() => _SortBottomSheetState();
}

class _SortBottomSheetState extends State<SortBottomSheet> {
  late String _tempSpeciality;
  late int _tempRating;

  @override
  void initState() {
    super.initState();
    _tempSpeciality = widget.initialSpeciality;
    _tempRating = widget.initialRating;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.fromLTRB(18.w, 20.h, 24.w, 32.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColors.inputBorderColor,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
          SizedBox(height: AppSpacing.s20),
          Text(
            'Sort By',
            style: GoogleFonts.inter(
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: AppSpacing.s16),
          Text(
            'Speciality',
            style: GoogleFonts.inter(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: AppSpacing.s10),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: ['All', 'General', 'Neurologic', 'Pediatric', 'Dentistry']
                .map(
                  (s) => AppSelectableChip(
                    label: s,
                    isSelected: _tempSpeciality == s,
                    onTap: () => setState(() => _tempSpeciality = s),
                  ),
                )
                .toList(),
          ),
          SizedBox(height: AppSpacing.s20),
          Text(
            'Rating',
            style: GoogleFonts.inter(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: AppSpacing.s10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [0, 1, 2, 3, 4, 5]
                  .map(
                    (r) => Padding(
                      padding: EdgeInsets.only(right: 8.w),
                      child: AppSelectableChip(
                        label: r == 0 ? 'All' : '★ $r',
                        isSelected: _tempRating == r,
                        onTap: () => setState(() => _tempRating = r),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          SizedBox(height: AppSpacing.s28),
          SizedBox(
            width: double.infinity,
            height: 52.h,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                widget.onApply(_tempSpeciality, _tempRating);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                shape: RoundedRectangleBorder(borderRadius: AppRadius.border16),
                elevation: 0,
              ),
              child: Text('Done', style: TextStyles.font16WhiteSemiBold),
            ),
          ),
        ],
      ),
    );
  }
}
