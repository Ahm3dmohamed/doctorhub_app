import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/core/widgets/app_back_button.dart';
import 'package:doctorhub_app/features/home/data/home_mock_data.dart';
import 'package:doctorhub_app/features/home/data/models/speciality_model.dart';
import 'package:doctorhub_app/features/home/presentation/widgets/speciality_grid_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Full-page doctor speciality grid screen — clean architecture implementation.
class DoctorSpecialityPage extends StatelessWidget {
  const DoctorSpecialityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<SpecialityModel> specialities = HomeMockData.specialities;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBackgroundColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: AppBackButton(),
        ),
        title: Text(
          'Doctor Speciality',
          style: TextStyles.font24BlackBold.copyWith(fontSize: 18.sp),
        ),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
        itemCount: specialities.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 20.h,
          crossAxisSpacing: 14.w,
          childAspectRatio: 0.9,
        ),
        itemBuilder: (context, index) {
          return SpecialityGridItem(item: specialities[index]);
        },
      ),
    );
  }
}
