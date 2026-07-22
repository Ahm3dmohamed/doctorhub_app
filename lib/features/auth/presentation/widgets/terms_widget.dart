import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class TermsWidget extends StatelessWidget {
  const TermsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: TextStyles.font12GrayRegular.copyWith(
          height: 1.5,
          color: AppColors.subtleText,
        ),
        children: [
          const TextSpan(text: 'By logging in, you agree to our '),
          TextSpan(
            text: 'Terms & Conditions',
            style: TextStyles.font12GrayRegular.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
              decoration: TextDecoration.underline,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                // UI placeholder for Terms & Conditions click
              },
          ),
          const TextSpan(text: ' and '),
          TextSpan(
            text: 'Privacy Policy',
            style: TextStyles.font12GrayRegular.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
              decoration: TextDecoration.underline,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                // UI placeholder for Privacy Policy click
              },
          ),
        ],
      ),
    );
  }
}
