import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/register_cubit.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/register_state.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/auth_header.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/auth_primary_button.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/email_field.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/password_field.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/phone_field.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/sign_in_section.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/social_login_section.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/terms_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/extensions/navigation.dart';

/// Composable Register form widget.
/// Wires all shared and register-specific widgets using [RegisterCubit] for UI state.
class RegisterForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController phoneController;

  const RegisterForm({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.phoneController,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: BlocBuilder<RegisterCubit, RegisterState>(
        buildWhen: (previous, current) =>
            previous.isPasswordVisible != current.isPasswordVisible,
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: AppSpacing.s32),

              // ── Header ──────────────────────────────────────────────────
              const AuthHeader(
                title: 'Create Account',
                subtitle:
                    "Sign up now and start exploring all that our app has to offer. We're excited to welcome you to our community!",
              ),

              SizedBox(height: AppSpacing.s32),

              // ── Email ────────────────────────────────────────────────────
              EmailField(controller: emailController),

              SizedBox(height: AppSpacing.s16),

              // ── Password ─────────────────────────────────────────────────
              PasswordField(
                controller: passwordController,
                isVisible: state.isPasswordVisible,
                onToggleVisibility: () =>
                    context.read<RegisterCubit>().togglePasswordVisibility(),
              ),

              SizedBox(height: AppSpacing.s16),

              // ── Phone ─────────────────────────────────────────────────────
              PhoneField(controller: phoneController),

              SizedBox(height: AppSpacing.s32),

              // ── Primary CTA ───────────────────────────────────────────────
              AuthPrimaryButton(
                label: 'Create Account',
                onPressed: () {
                  if (formKey.currentState?.validate() ?? false) {
                    context.pushReplacementNamed(Routes.home);
                  }
                },
              ),

              SizedBox(height: AppSpacing.s32),

              // ── Social Login ──────────────────────────────────────────────
              const SocialLoginSection(),

              SizedBox(height: AppSpacing.s32),

              // ── Footer ─────────────────────────────────────────────────────
              const Center(child: SignInSection()),

              SizedBox(height: AppSpacing.s24),

              // ── Terms ──────────────────────────────────────────────────────
              const Center(child: TermsWidget()),

              SizedBox(height: AppSpacing.s16),
            ],
          );
        },
      ),
    );
  }
}
