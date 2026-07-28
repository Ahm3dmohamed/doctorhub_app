import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Reusable circular avatar with an optional online-presence indicator.
///
/// Usage:
/// ```dart
/// AppAvatar(imagePath: PngImages.doctorImg, size: 48, isOnline: true)
/// ```
class AppAvatar extends StatelessWidget {
  const AppAvatar({
    super.key,
    required this.imagePath,
    this.size = 48,
    this.isOnline = false,
    this.borderColor,
    this.borderWidth = 2.0,
  });

  /// Local asset path or network URL for the avatar image.
  final String imagePath;

  /// Diameter of the avatar in logical pixels (will be adapted by ScreenUtil).
  final double size;

  /// When `true`, a green dot is shown at the bottom-right corner.
  final bool isOnline;

  /// Optional border colour drawn around the avatar circle.
  final Color? borderColor;

  final double borderWidth;

  @override
  Widget build(BuildContext context) {
    final radius = (size / 2).r;
    final indicatorSize = (size * 0.22).r;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // ── Avatar circle ──────────────────────────────────────────────────
        Container(
          width: size.r,
          height: size.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: borderColor != null
                ? Border.all(color: borderColor!, width: borderWidth)
                : null,
          ),
          child: ClipOval(
            child: _buildImage(radius),
          ),
        ),

        // ── Online indicator ───────────────────────────────────────────────
        if (isOnline)
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              width: indicatorSize,
              height: indicatorSize,
              decoration: BoxDecoration(
                color: const Color(0xFF22C55E),
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.scaffoldBackgroundColor,
                  width: 1.5,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildImage(double radius) {
    final isNetwork =
        imagePath.startsWith('http://') || imagePath.startsWith('https://');

    if (isNetwork) {
      return Image.network(
        imagePath,
        width: radius * 2,
        height: radius * 2,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _placeholder(radius),
      );
    }

    return Image.asset(
      imagePath,
      width: radius * 2,
      height: radius * 2,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => _placeholder(radius),
    );
  }

  Widget _placeholder(double radius) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: AppColors.inputFillColor,
      child: Icon(
        Icons.person_outline,
        size: radius,
        color: AppColors.subtleText,
      ),
    );
  }
}
