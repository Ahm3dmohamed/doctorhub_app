import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/core/utils/assets_paths/assets_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class DocLogoAndName extends StatelessWidget {
  const DocLogoAndName({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(SvgImages.docLogo, height: 40.h),
        SizedBox(width: 8.w),
        Text('DoctorHub', style: TextStyles.font24Blackw700Wight),
      ],
    );
  }
}
