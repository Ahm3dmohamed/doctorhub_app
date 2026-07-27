import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/utils/assets_paths/assets_images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Reusable Profile Avatar widget with editable pencil badge overlay.
class ProfileAvatarBadge extends StatelessWidget {
  const ProfileAvatarBadge({
    super.key,
    this.avatarPath = PngImages.doctorImg,
    this.size = 100,
    this.borderWidth = 4,
    this.showEditBadge = true,
    this.onEditTap,
  });

  final String avatarPath;
  final double size;
  final double borderWidth;
  final bool showEditBadge;
  final VoidCallback? onEditTap;

  @override
  Widget build(BuildContext context) {
    final double avatarSize = size.r;
    final double badgeSize = (size * 0.24).r;
    final double iconSize = (size * 0.12).r;

    return Stack(
      children: [
        // Main Avatar Circle
        Container(
          width: avatarSize,
          height: avatarSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFFDCD2FD),
            border: Border.all(
              color: Colors.white,
              width: borderWidth,
            ),
          ),
          child: ClipOval(
            child: Image.asset(
              avatarPath,
              fit: BoxFit.cover,
            ),
          ),
        ),

        // Optional Edit Badge Overlay
        if (showEditBadge)
          Positioned(
            bottom: 4,
            right: 4,
            child: GestureDetector(
              onTap: onEditTap,
              child: Container(
                width: badgeSize,
                height: badgeSize,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.inputBorderColor,
                    width: 1,
                  ),
                ),
                child: Icon(
                  CupertinoIcons.pencil,
                  size: iconSize,
                  color: AppColors.primaryColor,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
