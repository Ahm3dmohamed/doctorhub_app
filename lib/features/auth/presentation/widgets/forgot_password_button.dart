import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/core/utils/extensions/navigation.dart';
import 'package:flutter/material.dart';

class ForgotPasswordButton extends StatelessWidget {
  const ForgotPasswordButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushNamed(Routes.forgotPassword);
      },
      child: Text(
        'Forgot Password?',
        style: TextStyles.font13BlueSemiBold,
      ),
    );
  }
}
