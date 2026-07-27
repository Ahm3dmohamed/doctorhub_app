import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/core/widgets/app_back_button.dart';
import 'package:doctorhub_app/core/widgets/app_primary_button.dart';
import 'package:doctorhub_app/features/profile/data/profile_mock_data.dart';
import 'package:doctorhub_app/features/profile/presenation/widgets/payment_card_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Screen listing connected payment options with a button to add new methods.
class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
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
          'Payment',
          style: TextStyles.font24BlackBold.copyWith(fontSize: 18.sp),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              CupertinoIcons.slider_horizontal_3,
              color: AppColors.textPrimary,
              size: 22.r,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          child: Column(
            children: [
              // List of Connected Payment Cards
              Expanded(
                child: ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  itemCount: ProfileMockData.paymentMethods.length,
                  separatorBuilder: (_, __) => SizedBox(height: 14.h),
                  itemBuilder: (context, index) {
                    final item = ProfileMockData.paymentMethods[index];
                    return PaymentCardItem(item: item);
                  },
                ),
              ),
              SizedBox(height: 16.h),

              // Add New Payment Method Action Button
              AppPrimaryButton(
                label: 'Add New',
                onPressed: () {},
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }
}
