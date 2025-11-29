import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/features/auth/login/ui/login_screen.dart';
import 'package:doctorhub_app/features/onboarding/ui/onboarding_screen.dart';
import 'package:flutter/material.dart';

class AppRouters {
  // late final Object? arguments;
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onBoarding:
        return MaterialPageRoute(builder: (_) => const OnBoardingScreen());

      case Routes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Placeholder(), // Replace with your default screen
        );
    }
  }
}
