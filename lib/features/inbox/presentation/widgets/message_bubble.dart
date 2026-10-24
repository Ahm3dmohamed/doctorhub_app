import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/features/inbox/data/models/message_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

/// A single message bubble that handles ALL three content types in one widget:
///   • [MessageType.text]   — rounded coloured bubble with text
///   • [MessageType.images] — 2-column image grid inside a bubble
///   • [MessageType.file]   — file row with icon, name, size + download icon
///
/// Layout is aligned left (received) or right (sent) based on [message.isMe].
class MessageBubble extends StatelessWidget {
  const MessageBubble({super.key, required this.message});

  final MessageModel message;

  // ── Design tokens (derived from theme, never hardcoded) ──────────────────
  static const _sentBg = AppColors.primaryColor;
  static const Color _receivedBg = Color(0xFFEEF2FF);
  static const Color _sentText = Colors.white;
  static const _receivedText = AppColors.textPrimary;
  static const Color _fileIconBg = Color(0xFFDEEAFF);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: message.isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: message.isMe
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          _buildBubble(context),
          SizedBox(height: AppSpacing.s4),
          _Timestamp(timestamp: message.timestamp),
        ],
      ),
    );
  }

  Widget _buildBubble(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxWidth: 0.72.sw),
      decoration: BoxDecoration(
        color: message.isMe ? _sentBg : _receivedBg,
        borderRadius: _bubbleRadius(),
      ),
      child: ClipRRect(
        borderRadius: _bubbleRadius(),
        child: switch (message.type) {
          MessageType.text => _TextContent(message: message),
          MessageType.images => _ImageGridContent(message: message),
          MessageType.file => _FileContent(message: message),
        },
      ),
    );
  }

  BorderRadius _bubbleRadius() {
    const r = Radius.circular(18);
    const small = Radius.circular(4);
    return message.isMe
        ? const BorderRadius.only(
            topLeft: r,
            topRight: r,
            bottomLeft: r,
            bottomRight: small,
          )
        : const BorderRadius.only(
            topLeft: small,
            topRight: r,
            bottomLeft: r,
            bottomRight: r,
          );
  }
}

// ── Content sub-widgets ───────────────────────────────────────────────────────

class _TextContent extends StatelessWidget {
  const _TextContent({required this.message});
  final MessageModel message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.s14,
        vertical: AppSpacing.s10,
      ),
      child: Text(
        message.text ?? '',
        style: GoogleFonts.inter(
          fontSize: 13.sp,
          fontWeight: FontWeight.w400,
          color: message.isMe
              ? MessageBubble._sentText
              : MessageBubble._receivedText,
          height: 1.45,
        ),
      ),
    );
  }
}

class _ImageGridContent extends StatelessWidget {
  const _ImageGridContent({required this.message});
  final MessageModel message;

  @override
  Widget build(BuildContext context) {
    final urls = message.imageUrls;
    if (urls.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.all(AppSpacing.s6),
      child: LayoutBuilder(
        builder: (context, constraints) {
          const crossCount = 2;
          final spacing = AppSpacing.s4;
          final itemSize =
              (constraints.maxWidth - spacing * (crossCount - 1)) / crossCount;

          return Wrap(
            spacing: spacing,
            runSpacing: spacing,
            children: List.generate(
              urls.length,
              (i) => ClipRRect(
                borderRadius: AppRadius.border8,
                child: SizedBox(
                  width: itemSize,
                  height: itemSize,
                  child: Image.asset(
                    urls[i],
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: AppColors.inputFillColor,
                      child: Icon(
                        Icons.image_outlined,
                        color: AppColors.subtleText,
                        size: 24.r,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _FileContent extends StatelessWidget {
  const _FileContent({required this.message});
  final MessageModel message;

  @override
  Widget build(BuildContext context) {
    final isMe = message.isMe;
    final textColor = isMe ? Colors.white : AppColors.textPrimary;
    final subTextColor = isMe
        ? Colors.white.withValues(alpha: 0.75)
        : AppColors.subtleText;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.s12,
        vertical: AppSpacing.s10,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // File icon box
          Container(
            width: 36.r,
            height: 36.r,
            decoration: BoxDecoration(
              color: isMe
                  ? Colors.white.withValues(alpha: 0.2)
                  : MessageBubble._fileIconBg,
              borderRadius: AppRadius.border8,
            ),
            child: Icon(
              Icons.picture_as_pdf_outlined,
              color: isMe ? Colors.white : AppColors.primaryColor,
              size: 20.r,
            ),
          ),
          SizedBox(width: AppSpacing.s10),

          // File name + size
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message.fileName ?? 'Document',
                  style: GoogleFonts.inter(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: AppSpacing.s4),
                Text(
                  message.fileSize ?? '',
                  style: GoogleFonts.inter(
                    fontSize: 11.sp,
                    color: subTextColor,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: AppSpacing.s8),

          // Download icon
          Icon(
            Icons.download_outlined,
            color: isMe ? Colors.white : AppColors.primaryColor,
            size: 18.r,
          ),
        ],
      ),
    );
  }
}

// ── Shared timestamp ──────────────────────────────────────────────────────────

class _Timestamp extends StatelessWidget {
  const _Timestamp({required this.timestamp});
  final DateTime timestamp;

  @override
  Widget build(BuildContext context) {
    return Text(
      DateFormat('hh:mm a').format(timestamp),
      style: GoogleFonts.inter(fontSize: 10.sp, color: AppColors.subtleText),
    );
  }
}
