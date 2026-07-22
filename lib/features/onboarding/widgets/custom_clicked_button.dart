import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomClickedButton extends StatelessWidget {
  final VoidCallback onPressed;
  final Widget? child;

  const CustomClickedButton({
    super.key,
    required this.onPressed,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(AppColors.primaryColor),
        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0.r)),
        ),
        padding: WidgetStateProperty.all(
          EdgeInsets.symmetric(vertical: 14.0.h, horizontal: 60.0.w),
        ),
      ),
      onPressed: onPressed,
      child: child,
    );
  }
}
