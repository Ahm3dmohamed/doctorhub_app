import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// The persistent input bar at the bottom of the Chat screen.
///
/// Single source of truth for compose UI — text field, attachment,
/// gallery, camera, and send button are all managed here.
///
/// Callbacks are intentionally decoupled so the widget stays pure/testable.
class ChatInputBar extends StatefulWidget {
  const ChatInputBar({
    super.key,
    required this.onSend,
    this.onAttachment,
    this.onGallery,
    this.onCamera,
    this.focusNode,
  });

  final ValueChanged<String> onSend;
  final VoidCallback? onAttachment;
  final VoidCallback? onGallery;
  final VoidCallback? onCamera;
  final FocusNode? focusNode;

  @override
  State<ChatInputBar> createState() => _ChatInputBarState();
}

class _ChatInputBarState extends State<ChatInputBar> {
  late final TextEditingController _controller;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController()
      ..addListener(() {
        final hasText = _controller.text.trim().isNotEmpty;
        if (hasText != _hasText) setState(() => _hasText = hasText);
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleSend() {
    if (!_hasText) return;
    final text = _controller.text;
    _controller.clear();
    widget.onSend(text);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        color: AppColors.scaffoldBackgroundColor,
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.s12,
          vertical: AppSpacing.s10,
        ),
        child: Row(
          children: [
            // ── Text field ────────────────────────────────────────────────
            Expanded(
              child: Container(
                constraints: BoxConstraints(minHeight: 44.h),
                decoration: BoxDecoration(
                  color: AppColors.inputFillColor,
                  borderRadius: BorderRadius.circular(22.r),
                  border: Border.all(color: AppColors.inputBorderColor),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(width: AppSpacing.s14),
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        focusNode: widget.focusNode,
                        maxLines: 4,
                        minLines: 1,
                        textInputAction: TextInputAction.newline,
                        style: GoogleFonts.inter(
                          fontSize: 13.sp,
                          color: AppColors.textPrimary,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Type a message…',
                          hintStyle: GoogleFonts.inter(
                            fontSize: 13.sp,
                            color: AppColors.subtleText,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            vertical: AppSpacing.s10,
                          ),
                          isDense: true,
                        ),
                      ),
                    ),
                    // Attachment icon
                    _IconAction(
                      icon: Icons.attach_file_rounded,
                      onTap: widget.onAttachment,
                    ),
                    // Gallery icon
                    _IconAction(
                      icon: Icons.photo_outlined,
                      onTap: widget.onGallery,
                    ),
                    // Camera icon
                    _IconAction(
                      icon: Icons.camera_alt_outlined,
                      onTap: widget.onCamera,
                    ),
                    SizedBox(width: AppSpacing.s4),
                  ],
                ),
              ),
            ),
            SizedBox(width: AppSpacing.s10),

            // ── Send button ───────────────────────────────────────────────
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 44.r,
              height: 44.r,
              decoration: BoxDecoration(
                color: _hasText
                    ? AppColors.primaryColor
                    : AppColors.inputBorderColor,
                shape: BoxShape.circle,
                boxShadow: _hasText
                    ? [
                        BoxShadow(
                          color: AppColors.primaryColor.withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ]
                    : [],
              ),
              child: IconButton(
                onPressed: _hasText ? _handleSend : null,
                padding: EdgeInsets.zero,
                icon: Icon(
                  Icons.send_rounded,
                  color: Colors.white,
                  size: 20.r,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Private helpers ───────────────────────────────────────────────────────────

class _IconAction extends StatelessWidget {
  const _IconAction({required this.icon, this.onTap});
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.s6),
        child: Icon(icon, size: 20.r, color: AppColors.subtleText),
      ),
    );
  }
}
