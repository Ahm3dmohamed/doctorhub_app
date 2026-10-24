import 'package:doctorhub_app/core/config/supabase_config.dart';
import 'package:doctorhub_app/core/di/injection_container.dart';
import 'package:doctorhub_app/core/routes/app_routers.dart';
import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DocApp extends StatelessWidget {
  final AppRouters appRouters;
  final String? initialRoute;

  const DocApp({super.key, required this.appRouters, this.initialRoute});

  @override
  Widget build(BuildContext context) {
    // Automatically restore session: if valid Supabase session exists, start on Home
    bool isAuthenticated = false;
    try {
      if (SupabaseConfig.isInitialized && sl.isRegistered<AuthRepository>()) {
        isAuthenticated = sl<AuthRepository>().isAuthenticated;
      }
    } catch (_) {
      isAuthenticated = false;
    }

    final defaultInitialRoute = isAuthenticated
        ? Routes.home
        : Routes.onBoarding;

    final app = ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: "Doctor Reservation App",
          theme: ThemeData(
            primaryColor: AppColors.primaryColor,
            scaffoldBackgroundColor: AppColors.scaffoldBackgroundColor,
          ),
          debugShowCheckedModeBanner: false,
          initialRoute: initialRoute ?? defaultInitialRoute,
          onGenerateRoute: appRouters.generateRoute,
        );
      },
    );

    // Provide AuthSessionCubit globally if registered in DI
    if (sl.isRegistered<AuthSessionCubit>()) {
      return BlocProvider.value(value: sl<AuthSessionCubit>(), child: app);
    }

    return app;
  }
}
