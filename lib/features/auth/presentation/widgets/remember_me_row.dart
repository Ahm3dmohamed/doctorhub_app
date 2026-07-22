import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/login_cubit.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/login_state.dart';
import 'package:doctorhub_app/features/auth/presentation/widgets/forgot_password_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RememberMeRow extends StatelessWidget {
  const RememberMeRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        BlocBuilder<LoginCubit, LoginState>(
          buildWhen: (previous, current) =>
              previous.rememberMe != current.rememberMe,
          builder: (context, state) {
            final isChecked = state.rememberMe;
            return GestureDetector(
              onTap: () {
                context.read<LoginCubit>().toggleRememberMe();
              },
              behavior: HitTestBehavior.opaque,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedScale(
                    scale: isChecked ? 1.05 : 1.0,
                    duration: const Duration(milliseconds: 150),
                    child: SizedBox(
                      width: 24,
                      height: 24,
                      child: Checkbox(
                        value: isChecked,
                        onChanged: (_) {
                          context.read<LoginCubit>().toggleRememberMe();
                        },
                        activeColor: AppColors.primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                        side: const BorderSide(
                          color: AppColors.inputBorderColor,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Remember Me',
                    style: TextStyles.font14GrayRegular.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        const ForgotPasswordButton(),
      ],
    );
  }
}
