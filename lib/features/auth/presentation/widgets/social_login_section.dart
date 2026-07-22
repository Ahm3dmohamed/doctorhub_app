import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/core/utils/assets_paths/assets_images.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/social_login_button.dart';
import 'package:flutter/material.dart';

class SocialLoginSection extends StatelessWidget {
  final VoidCallback? onGoogleTap;
  final VoidCallback? onFacebookTap;
  final VoidCallback? onAppleTap;

  const SocialLoginSection({
    super.key,
    this.onGoogleTap,
    this.onFacebookTap,
    this.onAppleTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Expanded(
              child: Divider(color: AppColors.socialButtonBorder, thickness: 1),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.s12),
              child: Text(
                'Or sign in with',
                style: TextStyles.font12GrayRegular.copyWith(
                  color: AppColors.subtleText,
                ),
              ),
            ),
            const Expanded(
              child: Divider(color: AppColors.socialButtonBorder, thickness: 1),
            ),
          ],
        ),
        SizedBox(height: AppSpacing.s20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SocialLoginButton(svgPath: SvgImages.google, onTap: onGoogleTap),
            SizedBox(width: AppSpacing.s20),
            SocialLoginButton(
              svgPath: SvgImages.facebook,
              onTap: onFacebookTap,
            ),
            SizedBox(width: AppSpacing.s20),
            SocialLoginButton(svgPath: SvgImages.apple, onTap: onAppleTap),
          ],
        ),
      ],
    );
  }
}
