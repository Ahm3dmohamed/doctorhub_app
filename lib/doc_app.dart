import 'package:doctorhub_app/core/routes/app_routers.dart';
import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DocApp extends StatelessWidget {
  final AppRouters appRouters;
  const DocApp({super.key, required this.appRouters});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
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
          initialRoute: Routes.home,
          onGenerateRoute: appRouters.generateRoute,
        );
      },
    );
  }
}
