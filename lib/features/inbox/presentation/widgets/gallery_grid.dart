import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// A 3-column selectable image grid used in the inline gallery panel
/// and the full-screen Media Gallery page.
///
/// [imagePaths]          — list of asset/network paths to display.
/// [selectedIndices]     — currently ticked indices (multi-select).
/// [onToggle]            — called with the tapped index.
class GalleryGrid extends StatelessWidget {
  const GalleryGrid({
    super.key,
    required this.imagePaths,
    required this.selectedIndices,
    required this.onToggle,
  });

  final List<String> imagePaths;
  final List<int> selectedIndices;
  final ValueChanged<int> onToggle;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(AppSpacing.s8),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: AppSpacing.s4,
        mainAxisSpacing: AppSpacing.s4,
      ),
      itemCount: imagePaths.length,
      itemBuilder: (context, index) {
        final isSelected = selectedIndices.contains(index);
        return _GalleryCell(
          imagePath: imagePaths[index],
          isSelected: isSelected,
          selectionOrder: isSelected ? selectedIndices.indexOf(index) + 1 : 0,
          onTap: () => onToggle(index),
        );
      },
    );
  }
}

// ── Private sub-widgets ───────────────────────────────────────────────────────

class _GalleryCell extends StatelessWidget {
  const _GalleryCell({
    required this.imagePath,
    required this.isSelected,
    required this.selectionOrder,
    required this.onTap,
  });

  final String imagePath;
  final bool isSelected;

  /// 1-based selection order shown inside the selection badge; 0 means unselected.
  final int selectionOrder;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Image
          ClipRRect(
            borderRadius: AppRadius.border8,
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: AppColors.inputFillColor,
                child: Icon(
                  Icons.image_outlined,
                  color: AppColors.subtleText,
                  size: 28.r,
                ),
              ),
            ),
          ),

          // Selection overlay + badge
          AnimatedOpacity(
            opacity: isSelected ? 1 : 0,
            duration: const Duration(milliseconds: 150),
            child: ClipRRect(
              borderRadius: AppRadius.border8,
              child: Container(
                color: AppColors.primaryColor.withValues(alpha: 0.35),
              ),
            ),
          ),

          // Selection badge (top-right)
          Positioned(
            top: 6.r,
            right: 6.r,
            child: AnimatedScale(
              scale: isSelected ? 1 : 0,
              duration: const Duration(milliseconds: 150),
              child: Container(
                width: 20.r,
                height: 20.r,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
                alignment: Alignment.center,
                child: Text(
                  '$selectionOrder',
                  style: GoogleFonts.inter(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
