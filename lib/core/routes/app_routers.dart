import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/features/auth/presentation/pages/login_page.dart';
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

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Placeholder(), // Replace with your default screen
        );
    }
  }
}
