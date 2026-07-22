import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/utils/extensions/navigation.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/forgot_password_cubit.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/app_text_field.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/auth_header.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/auth_primary_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Screen 1: Forgot Password
class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailOrPhoneController =
      TextEditingController();

  bool _isMounted = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() => _isMounted = true);
      }
    });
  }

  @override
  void dispose() {
    _emailOrPhoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ForgotPasswordCubit>(
      create: (_) => ForgotPasswordCubit(),
      child: Scaffold(
        backgroundColor: AppColors.scaffoldBackgroundColor,
        appBar: AppBar(
          backgroundColor: AppColors.scaffoldBackgroundColor,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(CupertinoIcons.back, color: AppColors.textPrimary),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: SafeArea(
          child: AnimatedOpacity(
            opacity: _isMounted ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOut,
            child: Padding(
              padding: AppSpacing.outerPadding,
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: AppSpacing.s12),
                    const AuthHeader(
                      title: 'Forgot Password',
                      subtitle:
                          'At our app, we take the security of your information seriously.',
                    ),
                    SizedBox(height: AppSpacing.s35),
                    AppTextField(
                      controller: _emailOrPhoneController,
                      hintText: 'Email or Phone Number',
                      prefixIcon: const Icon(
                        CupertinoIcons.mail,
                        color: AppColors.subtleText,
                        size: 20,
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter your email or phone number';
                        }
                        return null;
                      },
                    ),
                    const Spacer(),
                    AuthPrimaryButton(
                      label: 'Reset Password',
                      onPressed: () {
                        if (_formKey.currentState?.validate() ?? false) {
                          context.pushNamed(Routes.fillProfile);
                        }
                      },
                    ),
                    SizedBox(height: AppSpacing.s20),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
