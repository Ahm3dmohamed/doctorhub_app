import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/features/auth/presentation/pages/face_id_page.dart';
import 'package:doctorhub_app/features/auth/presentation/pages/fill_profile_page.dart';
import 'package:doctorhub_app/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:doctorhub_app/features/auth/presentation/pages/login_page.dart';
import 'package:doctorhub_app/features/auth/presentation/pages/otp_verification_page.dart';
import 'package:doctorhub_app/features/auth/presentation/pages/register_page.dart';
import 'package:doctorhub_app/features/onboarding/ui/onboarding_screen.dart';
import 'package:flutter/material.dart';

class AppRouters {
  // late final Object? arguments;
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onBoarding:
        return MaterialPageRoute(builder: (_) => const OnBoardingScreen());

      case Routes.login:
        return MaterialPageRoute(builder: (_) => const LoginPage());

      case Routes.register:
        return MaterialPageRoute(builder: (_) => const RegisterPage());

      case Routes.forgotPassword:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordPage());

      case Routes.fillProfile:
        return MaterialPageRoute(builder: (_) => const FillProfilePage());

      case Routes.otpVerification:
        return MaterialPageRoute(builder: (_) => const OtpVerificationPage());

      case Routes.faceId:
        return MaterialPageRoute(builder: (_) => const FaceIdPage());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Placeholder(), // Replace with your default screen
        );
    }
  }
}
