import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SpecialityModel {
  final String title;
  final IconData icon;
  final Color iconColor;
  final Color bgColor;

  const SpecialityModel({
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
  });
}

/// Doctor Speciality horizontal list section matching design.
class DoctorSpecialitySection extends StatelessWidget {
  const DoctorSpecialitySection({super.key});

  static const List<SpecialityModel> specialities = [
    SpecialityModel(
      title: 'General',
      icon: Icons.medical_services_outlined,
      iconColor: Color(0xFF247CFF),
      bgColor: Color(0xFFF4F8FF),
    ),
    SpecialityModel(
      title: 'Neurologic',
      icon: Icons.psychology_outlined,
      iconColor: Color(0xFFFF4D4F),
      bgColor: Color(0xFFFFF2F2),
    ),
    SpecialityModel(
      title: 'Pediatric',
      icon: Icons.child_care_outlined,
      iconColor: Color(0xFFFF7A00),
      bgColor: Color(0xFFFFF5EC),
    ),
    SpecialityModel(
      title: 'Radiology',
      icon: Icons.biotech_outlined,
      iconColor: Color(0xFF722ED1),
      bgColor: Color(0xFFF9F0FF),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: specialities.map((item) => _SpecialityItem(item: item)).toList(),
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
