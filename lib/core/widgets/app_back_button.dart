import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// A reusable circular back-navigation button matching the app design system.
///
/// Pops the current route on tap, or invokes [onTap] if provided.
class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => Navigator.of(context).pop(),
      child: Container(
        width: 38.r,
        height: 38.r,
        decoration: BoxDecoration(
          color: AppColors.inputFillColor,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.inputBorderColor),
        ),
        child: Icon(
          CupertinoIcons.chevron_back,
          size: 18.r,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}
