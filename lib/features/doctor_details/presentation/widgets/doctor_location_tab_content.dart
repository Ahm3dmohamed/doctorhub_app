import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/features/doctor_details/data/models/doctor_details_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Location tab content view displaying practice clinic address
/// and a high-fidelity static map placeholder card.
class DoctorLocationTabContent extends StatelessWidget {
  final DoctorDetailsModel details;

  const DoctorLocationTabContent({super.key, required this.details});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            details.practicePlaceName,
            style: GoogleFonts.inter(
              fontSize: 15.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: AppSpacing.s8),
          Text(
            details.practicePlaceAddress,
            style: GoogleFonts.inter(
              fontSize: 13.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.subtleText,
            ),
          ),
          SizedBox(height: AppSpacing.s16),
          Divider(
            height: 1,
            color: AppColors.inputBorderColor.withValues(alpha: 0.6),
          ),
          SizedBox(height: AppSpacing.s20),
          Text(
            'Location Map',
            style: GoogleFonts.inter(
              fontSize: 15.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: AppSpacing.s14),
          _buildMapCard(context),
          SizedBox(height: AppSpacing.s32),
        ],
      ),
    );
  }

  Widget _buildMapCard(BuildContext context) {
    return Container(
      height: 250.h,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFFE5E9F0),
        borderRadius: AppRadius.border16,
        border: Border.all(color: AppColors.inputBorderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background Map Graphic Simulation
          CustomPaint(
            size: Size.infinite,
            painter: _MapPainter(),
          ),

          // Central Red Pin Marker with pulse glow shadow
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFF4D4F).withValues(alpha: 0.35),
                      blurRadius: 16,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: Icon(
                  Icons.location_on_sharp,
                  color: const Color(0xFFFF4D4F),
                  size: 44.r,
                ),
              ),
              Container(
                width: 14.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
            ],
          ),

          // Clinic Overlay pill at bottom right
          Positioned(
            bottom: 12.h,
            left: 12.w,
            right: 12.w,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.92),
                borderRadius: AppRadius.border12,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.local_hospital_rounded,
                    color: AppColors.primaryColor,
                    size: 20.r,
                  ),
                  SizedBox(width: AppSpacing.s10),
                  Expanded(
                    child: Text(
                      '${details.doctor.hospital} • ${details.practicePlaceAddress}',
                      style: GoogleFonts.inter(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Custom painter for generating a crisp vector map visual preview.
class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()..color = const Color(0xFFF1F5F9);
    canvas.drawRect(Offset.zero & size, bgPaint);

    // Park area green patch
    final parkPaint = Paint()..color = const Color(0xFFD1FAE5);
    final parkPath = Path()
      ..moveTo(size.width * 0.5, size.height * 0.1)
      ..lineTo(size.width * 0.9, size.height * 0.05)
      ..lineTo(size.width * 0.85, size.height * 0.45)
      ..lineTo(size.width * 0.55, size.height * 0.4)
      ..close();
    canvas.drawPath(parkPath, parkPaint);

    // River blue curve
    final riverPaint = Paint()
      ..color = const Color(0xFFBAE6FD)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14.w;
    final riverPath = Path()
      ..moveTo(0, size.height * 0.75)
      ..cubicTo(
        size.width * 0.3,
        size.height * 0.5,
        size.width * 0.6,
        size.height * 0.9,
        size.width,
        size.height * 0.65,
      );
    canvas.drawPath(riverPath, riverPaint);

    // Main road lines
    final roadPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.w;

    final roadPath1 = Path()
      ..moveTo(size.width * 0.1, 0)
      ..lineTo(size.width * 0.4, size.height);
    canvas.drawPath(roadPath1, roadPaint);

    final roadPath2 = Path()
      ..moveTo(0, size.height * 0.35)
      ..lineTo(size.width, size.height * 0.35);
    canvas.drawPath(roadPath2, roadPaint);

    final roadPath3 = Path()
      ..moveTo(0, size.height * 0.6)
      ..lineTo(size.width, size.height * 0.4);
    canvas.drawPath(roadPath3, roadPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
