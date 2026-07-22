import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/// Footer prompt on the Register screen directing existing users to Sign In.
/// Mirror of [SignUpSection] but navigates back instead of forward.
class SignInSection extends StatelessWidget {
  final VoidCallback? onSignInTap;

  const SignInSection({
    super.key,
    this.onSignInTap,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        children: [
          TextSpan(
            text: 'Already have an account? ',
            style: TextStyles.font14GrayRegular,
          ),
          TextSpan(
            text: 'Sign In',
            style: TextStyles.font13BlueSemiBold.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryColor,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                // Navigate back to login — ready for navigation integration
                if (onSignInTap != null) {
                  onSignInTap!();
                } else {
                  Navigator.of(context).pop();
                }
              },
          ),
        ],
      ),
    );
  }
}
