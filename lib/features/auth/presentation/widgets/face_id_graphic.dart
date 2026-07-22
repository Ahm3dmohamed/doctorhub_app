import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Face ID visual graphic with soft circular container background.
class FaceIdGraphic extends StatelessWidget {
  const FaceIdGraphic({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 220.r,
        height: 220.r,
        decoration: BoxDecoration(
          color: AppColors.primaryColor.withValues(alpha: 0.05),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Container(
            width: 140.r,
            height: 140.r,
            decoration: BoxDecoration(
              color: AppColors.primaryColor.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(
              CupertinoIcons.viewfinder,
              size: 72.r,
              color: AppColors.primaryColor,
            ),
          ),
        ),
      ),
    );
  }
}
