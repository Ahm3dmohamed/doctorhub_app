import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Top header widget: greeting text + notification bell.
class HomeHeader extends StatelessWidget {
  final String userName;

  const HomeHeader({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hi, $userName!',
                style: TextStyles.font24BlackBold,
              ),
              SizedBox(height: AppSpacing.s4),
              Text(
                'How Are you Today?',
                style: TextStyles.font14GrayRegular,
              ),
            ],
          ),
        ),
        _NotificationBell(),
      ],
    );
  }
}

class _NotificationBell extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pushNamed(Routes.notification),
      child: Container(
        width: 42.r,
        height: 42.r,
        decoration: BoxDecoration(
          color: AppColors.inputFillColor,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.inputBorderColor),
        ),
        child: Icon(
          CupertinoIcons.bell,
          size: 18.r,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}
