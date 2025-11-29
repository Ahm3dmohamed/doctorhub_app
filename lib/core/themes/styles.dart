import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TextStyles {
  static TextStyle font24Blackw700Wight = TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );

  static TextStyle font32BlueBold = TextStyle(
    fontSize: 32.sp,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryColor,
  );
  static TextStyle font24Grayw400Wight = TextStyle(
    fontSize: 13.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.grayColor,
  );
  static TextStyle fontWhiteSemiBold = TextStyle(
    fontSize: 17.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.white,
  );
}
