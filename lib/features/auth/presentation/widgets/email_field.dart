import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class EmailField extends StatelessWidget {
  final TextEditingController? controller;

  const EmailField({super.key, this.controller});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      style: TextStyles.font14DarkBlueMedium,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter a valid email address';
        }
        if (!RegExp(
          r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
        ).hasMatch(value.trim())) {
          return 'Please enter a valid email address';
        }
        return null;
      },
      decoration: InputDecoration(
        labelText: "example@gmail.com",
        labelStyle: TextStyles.font14GrayRegular,
        filled: true,
        fillColor: AppColors.inputFillColor,
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSpacing.s20,
          vertical: AppSpacing.s16,
        ),
        prefixIcon: Icon(
          CupertinoIcons.mail,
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
