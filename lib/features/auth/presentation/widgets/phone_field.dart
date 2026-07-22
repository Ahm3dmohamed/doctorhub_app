import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Phone number input field for the Register screen.
/// Matches the visual language of [EmailField] and [PasswordField].
class PhoneField extends StatelessWidget {
  final TextEditingController? controller;

  const PhoneField({
    super.key,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.phone,
      textInputAction: TextInputAction.done,
      style: TextStyles.font14DarkBlueMedium,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
      ],
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter your phone number';
        }
        if (value.trim().length < 7) {
          return 'Please enter a valid phone number';
        }
        return null;
      },
      decoration: InputDecoration(
        hintText: 'Phone Number',
        hintStyle: TextStyles.font14LightGrayRegular,
        filled: true,
        fillColor: AppColors.inputFillColor,
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSpacing.s20,
          vertical: AppSpacing.s16,
        ),
        prefixIcon: const Icon(
          CupertinoIcons.phone,
          color: AppColors.subtleText,
          size: 20,
        ),
        border: OutlineInputBorder(
          borderRadius: AppRadius.border16,
          borderSide: const BorderSide(color: AppColors.inputBorderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.border16,
          borderSide: const BorderSide(color: AppColors.inputBorderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.border16,
          borderSide: const BorderSide(
            color: AppColors.inputFocusedBorderColor,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppRadius.border16,
          borderSide: const BorderSide(
            color: AppColors.inputErrorBorderColor,
            width: 1.5,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: AppRadius.border16,
          borderSide: const BorderSide(
            color: AppColors.inputErrorBorderColor,
            width: 1.5,
          ),
        ),
      ),
    );
  }
}
