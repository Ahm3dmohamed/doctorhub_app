import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/utils/extensions/navigation.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/forgot_password_cubit.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/auth_header.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/auth_primary_button.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/face_id_graphic.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Screen 4: Face ID Setup
class FaceIdPage extends StatefulWidget {
  const FaceIdPage({super.key});

  @override
  State<FaceIdPage> createState() => _FaceIdPageState();
}

class _FaceIdPageState extends State<FaceIdPage> {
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: AppSpacing.s12),
                  const AuthHeader(
                    title: 'Face ID',
                    subtitle:
                        'Add a Face ID to make your account more secure and easy to sign in.',
                  ),
                  const Spacer(),
                  const FaceIdGraphic(),
                  const Spacer(),
                  AuthPrimaryButton(
                    label: 'Submit',
                    onPressed: () {
                      context.pushAndRemoveUntil(
                        Routes.login,
                        predicate: (route) => false,
                      );
                    },
                  ),
                  SizedBox(height: AppSpacing.s20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
