import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/login_cubit.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/login_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PasswordField extends StatelessWidget {
  final TextEditingController? controller;

  const PasswordField({super.key, this.controller});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      buildWhen: (previous, current) =>
          previous.isPasswordVisible != current.isPasswordVisible,
      builder: (context, state) {
        final isVisible = state.isPasswordVisible;
        return TextFormField(
          controller: controller,
          obscureText: !isVisible,
          textInputAction: TextInputAction.done,
          style: TextStyles.font14DarkBlueMedium,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your password';
            }
            if (value.length < 6) {
              return 'Password must be at least 6 characters';
            }
            return null;
          },
          decoration: InputDecoration(
            hintText: 'Password',
            hintStyle: TextStyles.font14LightGrayRegular,
            filled: true,
            fillColor: AppColors.inputFillColor,
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSpacing.s20,
              vertical: AppSpacing.s16,
            ),
            prefixIcon: Icon(
              CupertinoIcons.lock,
              color: AppColors.subtleText,
              size: 20,
            ),
            suffixIcon: IconButton(
              splashRadius: 20,
              icon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                transitionBuilder: (child, animation) =>
                    ScaleTransition(scale: animation, child: child),
                child: Icon(
                  isVisible ? CupertinoIcons.eye_slash : CupertinoIcons.eye,
                  key: ValueKey<bool>(isVisible),
                  color: isVisible
                      ? AppColors.primaryColor
                      : AppColors.subtleText,
                  size: 20,
                ),
              ),
              onPressed: () {
                context.read<LoginCubit>().togglePasswordVisibility();
              },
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
      },
    );
  }
}
