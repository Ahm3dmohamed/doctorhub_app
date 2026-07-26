import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/features/home/data/home_mock_data.dart';
import 'package:doctorhub_app/features/home/data/models/speciality_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

export 'package:doctorhub_app/features/home/data/models/speciality_model.dart';

/// Doctor Speciality horizontal list section matching design.
class DoctorSpecialitySection extends StatelessWidget {
  const DoctorSpecialitySection({super.key});

  @override
  Widget build(BuildContext context) {
    final specialities = HomeMockData.specialities.take(4).toList();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: specialities
          .map((item) => _SpecialityItem(item: item))
          .toList(),
    );
  }
}

class _SpecialityItem extends StatelessWidget {
  final SpecialityModel item;

  const _SpecialityItem({required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 64.r,
          height: 64.r,
          decoration: BoxDecoration(
            color: item.bgColor,
            shape: BoxShape.circle,
          ),
          child: Icon(
            item.icon,
            size: 28.r,
            color: item.iconColor,
          ),
        ),
        SizedBox(height: AppSpacing.s8),
        Text(
          item.title,
          style: TextStyles.font12GrayRegular.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
