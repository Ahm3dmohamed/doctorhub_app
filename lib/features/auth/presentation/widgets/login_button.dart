import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:flutter/material.dart';

class LoginButton extends StatefulWidget {
  final VoidCallback? onPressed;

  const LoginButton({
    super.key,
    this.onPressed,
  });

  @override
  State<LoginButton> createState() => _LoginButtonState();
}

class _LoginButtonState extends State<LoginButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _isPressed ? 0.98 : 1.0,
      duration: const Duration(milliseconds: 100),
      child: Container(
        width: double.infinity,
        height: 52,
        decoration: BoxDecoration(
          borderRadius: AppRadius.border16,
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryColor.withValues(alpha: 0.28),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: widget.onPressed,
          onHover: (hovering) {
            setState(() {
              _isPressed = hovering;
            });
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: AppRadius.border16,
            ),
            padding: EdgeInsets.symmetric(
              vertical: AppSpacing.s14,
            ),
          ),
          child: Text(
            'Log In',
            style: TextStyles.font16WhiteSemiBold.copyWith(
              letterSpacing: 0.3,
            ),
          ),
        ),
      ),
    );
  }
}
