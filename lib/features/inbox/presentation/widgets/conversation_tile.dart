import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/core/widgets/app_avatar.dart';
import 'package:doctorhub_app/features/inbox/data/models/conversation_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// A single row in the Inbox list representing one conversation thread.
///
/// Shows [AppAvatar] with online indicator, doctor name + speciality,
/// last message preview, timestamp, and an unread-count badge.
class ConversationTile extends StatelessWidget {
  const ConversationTile({
    super.key,
    required this.conversation,
    required this.onTap,
  });

  final ConversationModel conversation;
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
            // ── Avatar ──────────────────────────────────────────────────────
            AppAvatar(
              imagePath: conversation.imagePath,
              size: 52,
              isOnline: conversation.isOnline,
            ),
            SizedBox(width: AppSpacing.s12),

            // ── Name + last message ─────────────────────────────────────────
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    conversation.doctorName,
                    style: TextStyles.font14DarkBlueMedium.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 14.sp,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: AppSpacing.s4),
                  Text(
                    conversation.lastMessage,
                    style: TextStyles.font12GrayRegular.copyWith(
                      color: conversation.unreadCount > 0
                          ? AppColors.textPrimary
                          : AppColors.subtleText,
                      fontWeight: conversation.unreadCount > 0
                          ? FontWeight.w500
                          : FontWeight.w400,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            SizedBox(width: AppSpacing.s8),

            // ── Time + unread badge ─────────────────────────────────────────
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  conversation.lastMessageTime,
                  style: TextStyles.font12GrayRegular.copyWith(
                    fontSize: 11.sp,
                    color: conversation.unreadCount > 0
                        ? AppColors.primaryColor
                        : AppColors.subtleText,
                  ),
                ),
                SizedBox(height: AppSpacing.s6),
                if (conversation.unreadCount > 0)
                  _UnreadBadge(count: conversation.unreadCount)
                else
                  SizedBox(height: 18.r),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── Private sub-widgets ───────────────────────────────────────────────────────

class _UnreadBadge extends StatelessWidget {
  const _UnreadBadge({required this.count});
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minWidth: 18.r),
      height: 18.r,
      padding: EdgeInsets.symmetric(horizontal: 5.w),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(9.r),
      ),
      alignment: Alignment.center,
      child: Text(
        count > 99 ? '99+' : '$count',
        style: GoogleFonts.inter(
          fontSize: 10.sp,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }
}
