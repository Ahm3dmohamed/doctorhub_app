import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:flutter/material.dart';

/// Generic authentication header used across all auth screens.
/// Accepts [title] and [subtitle] to remain screen-agnostic.
class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const AuthHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyles.font24BlackBold.copyWith(
            color: AppColors.primaryColor,
            fontSize: 26,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: AppSpacing.s8),
        Text(
          subtitle,
          style: TextStyles.font14GrayRegular.copyWith(
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
