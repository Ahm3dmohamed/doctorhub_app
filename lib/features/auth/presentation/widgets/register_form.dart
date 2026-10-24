import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/utils/extensions/navigation.dart';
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

/// Composable Register form widget.
/// Wires all shared and register-specific widgets using [RegisterCubit] for UI and Supabase sign-up.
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

  void _onRegisterPressed(BuildContext context) {
    if (formKey.currentState?.validate() ?? false) {
      FocusScope.of(context).unfocus();
      context.read<RegisterCubit>().register(
        email: emailController.text,
        password: passwordController.text,
        phone: phoneController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: BlocConsumer<RegisterCubit, RegisterState>(
        listener: (context, state) {
          if (state.isSuccess) {
            context.pushReplacementNamed(Routes.home);
          } else if (state.isConfirmationEmailSent) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (ctx) => AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                title: const Text('Account Created'),
                content: const Text(
                  'Your account has been created. A verification link was sent to your email. Please verify your email before logging in.',
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(ctx).pop();
                      context.pushReplacementNamed(Routes.login);
                    },
                    child: const Text('Go to Login'),
                  ),
                ],
              ),
            );
          } else if (state.isFailure && state.errorMessage != null) {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                backgroundColor: Colors.redAccent,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            );
          }
        },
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
                isLoading: state.isLoading,
                onPressed: () => _onRegisterPressed(context),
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
