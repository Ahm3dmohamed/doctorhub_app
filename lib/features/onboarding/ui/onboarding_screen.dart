import 'package:doctorhub_app/core/routes/app_routers.dart';
import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/core/utils/extensions/navigation.dart';
import 'package:doctorhub_app/features/onboarding/widgets/custom_clicked_button.dart';
import 'package:doctorhub_app/features/onboarding/widgets/doc_image_and_text.dart';
import 'package:doctorhub_app/features/onboarding/widgets/doc_logo_and_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(top: 30.h, bottom: 30.h),
            child: Column(
              children: [
                DocLogoAndName(),
                SizedBox(height: 35.h),
                DoctorImageAndText(),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30.w),
                  child: Column(
                    children: [
                      Text(
                        "Manage and schedule all of your medical appointments easily with Docdoc to get a new experience.",
                        style: TextStyles.fontWhiteSemiBold,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 25.h),
                CustomClickedButton(
                  onPressed: () {
                    context.pushNamed(Routes.login);
                  },
                  child: Text("Get Started"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
