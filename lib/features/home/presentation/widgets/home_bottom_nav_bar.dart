import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/utils/assets_paths/assets_images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Custom Bottom Navigation Bar matching exact Homepage design:
/// - Tab 0: Home (🏠)
/// - Tab 1: Inbox / Messages (💬 with red unread badge)
/// - Tab 2: Search (🔍 prominent center squircle button)
/// - Tab 3: Book Appointment (📅)
/// - Tab 4: Profile (👤 avatar)
class HomeBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int>? onTabSelected;

  const HomeBottomNavBar({
    super.key,
    this.selectedIndex = 0,
    this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 86.h,
      child: Stack(
        alignment: Alignment.bottomCenter,
        clipBehavior: Clip.none,
        children: [
          // White navigation bar background
          Container(
            height: 66.h,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 20,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // ── Tab 0: Home ─────────────────────────────────────────────
                IconButton(
                  onPressed: () => onTabSelected?.call(0),
                  icon: Icon(
                    CupertinoIcons.house,
                    color: selectedIndex == 0
                        ? AppColors.primaryColor
                        : AppColors.subtleText,
                    size: 26.r,
                  ),
                ),

                // ── Tab 1: Inbox / Messages ─────────────────────────────────
                Stack(
                  children: [
                    IconButton(
                      onPressed: () => onTabSelected?.call(1),
                      icon: Icon(
                        CupertinoIcons.chat_bubble_text,
                        color: selectedIndex == 1
                            ? AppColors.primaryColor
                            : AppColors.subtleText,
                        size: 26.r,
                      ),
                    ),
                    Positioned(
                      top: 10.h,
                      right: 10.w,
                      child: Container(
                        width: 8.r,
                        height: 8.r,
                        decoration: const BoxDecoration(
                          color: Color(0xFFFF4D4F),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),

                // ── Center Gap for Floating Search ───────────────────────────
                SizedBox(width: 56.w),

                // ── Tab 3: Book Appointment ─────────────────────────────────
                IconButton(
                  onPressed: () => onTabSelected?.call(3),
                  icon: Icon(
                    CupertinoIcons.calendar,
                    color: selectedIndex == 3
                        ? AppColors.primaryColor
                        : AppColors.subtleText,
                    size: 26.r,
                  ),
                ),

                // ── Tab 4: Profile ───────────────────────────────────────────
                GestureDetector(
                  onTap: () => onTabSelected?.call(4),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: selectedIndex == 4
                            ? AppColors.primaryColor
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: CircleAvatar(
                      radius: 14.r,
                      backgroundImage: const AssetImage(PngImages.doctorImg),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Tab 2: Floating Center Search Squircle Button ─────────────────
          Positioned(
            top: 0,
            child: GestureDetector(
              onTap: () => onTabSelected?.call(2),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 60.r,
                height: 60.r,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(22.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryColor.withValues(alpha: 0.35),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Icon(
                  CupertinoIcons.search,
                  color: Colors.white,
                  size: 28.r,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

