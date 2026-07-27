import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/login_cubit.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/login_state.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/auth_header.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/auth_primary_button.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/email_field.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/password_field.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/remember_me_row.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/sign_up_section.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/social_login_section.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/terms_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/extensions/navigation.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isMounted = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          _isMounted = true;
        });
      }
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<LoginCubit>(
      create: (context) => LoginCubit(),
      child: Scaffold(
        backgroundColor: AppColors.scaffoldBackgroundColor,
        body: SafeArea(
          child: AnimatedOpacity(
            opacity: _isMounted ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOut,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: AppSpacing.outerPadding,
              child: Form(
                key: _formKey,
                child: BlocBuilder<LoginCubit, LoginState>(
                  buildWhen: (previous, current) =>
                      previous.isPasswordVisible != current.isPasswordVisible,
                  builder: (context, state) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: AppSpacing.s32),
                        const AuthHeader(
                          title: 'Welcome Back',
                          subtitle:
                              "We're excited to have you back, can't wait to see what you've been up to since you last logged in.",
                        ),
                        SizedBox(height: AppSpacing.s35),
                        EmailField(controller: _emailController),
                        SizedBox(height: AppSpacing.s24),
                        PasswordField(
                          controller: _passwordController,
                          isVisible: state.isPasswordVisible,
                          onToggleVisibility: () => context
                              .read<LoginCubit>()
                              .togglePasswordVisibility(),
                        ),
                        SizedBox(height: AppSpacing.s20),
                        const RememberMeRow(),
                        SizedBox(height: AppSpacing.s37),
                        AuthPrimaryButton(
                          label: 'Log In',
                          onPressed: () {
                            if (_formKey.currentState?.validate() ?? false) {
                              context.pushReplacementNamed(Routes.home);
                            }
                          },
                        ),
                        SizedBox(height: AppSpacing.s37),
                        const SocialLoginSection(),
                        SizedBox(height: AppSpacing.s32),
                        const Center(child: SignUpSection()),
                        SizedBox(height: AppSpacing.s28),
                        const Center(child: TermsWidget()),
                        SizedBox(height: AppSpacing.s16),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
