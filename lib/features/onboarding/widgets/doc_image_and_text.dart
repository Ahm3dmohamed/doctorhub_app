import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/core/utils/assets_paths/assets_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class DoctorImageAndText extends StatelessWidget {
  const DoctorImageAndText({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SvgPicture.asset(SvgImages.docDocLogo),

        Container(
          foregroundDecoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.white, Colors.white.withOpacity(0.0)],
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              stops: [0.14, 0.4],
            ),
          ),
          child: Image.asset(PngImages.doctorImage),
        ),
        Positioned(
          bottom: 80.h,
          right: 0,
          left: 0,
          height: 1.4,
          child: Text(
            'Find Your Desired\nDoctor Easily',
            style: TextStyles.font32BlueBold,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
