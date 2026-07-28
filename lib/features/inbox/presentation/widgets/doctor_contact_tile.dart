import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/widgets/app_avatar.dart';
import 'package:doctorhub_app/features/inbox/data/models/conversation_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// A single doctor row in the Create New Message screen.
///
/// Intentionally simpler than [ConversationTile] — no last-message or badge.
class DoctorContactTile extends StatelessWidget {
  const DoctorContactTile({
    super.key,
    required this.contact,
    required this.onTap,
  });

  final ConversationModel contact;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.border12,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.s16,
          vertical: AppSpacing.s12,
        ),
        child: Row(
          children: [
            AppAvatar(
              imagePath: contact.imagePath,
              size: 48,
              isOnline: contact.isOnline,
            ),
            SizedBox(width: AppSpacing.s12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    contact.doctorName,
                    style: GoogleFonts.inter(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: AppSpacing.s4),
                  Text(
                    contact.speciality,
                    style: GoogleFonts.inter(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.subtleText,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: AppColors.subtleText,
              size: 20.r,
            ),
          ],
        ),
      ),
    );
  }
}
