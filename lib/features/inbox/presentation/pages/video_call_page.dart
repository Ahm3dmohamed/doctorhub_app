import 'dart:async';
import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/utils/assets_paths/assets_images.dart';
import 'package:doctorhub_app/features/inbox/data/models/conversation_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Full-screen Video Call UI.
///
/// Features:
/// - Full-screen background showing doctor stream/video mock
/// - Top left back button & status header
/// - Top right picture-in-picture (PiP) user camera preview
/// - Live call duration timer
/// - Doctor info overlay (name, speciality)
/// - Bottom controls: Speaker toggle, Video toggle, Mic toggle, End Call (red circle)
class VideoCallPage extends StatefulWidget {
  const VideoCallPage({super.key});

  @override
  State<VideoCallPage> createState() => _VideoCallPageState();
}

class _VideoCallPageState extends State<VideoCallPage> {
  bool _isMuted = false;
  bool _isVideoOff = false;
  bool _isSpeakerOn = true;

  int _callSeconds = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() => _callSeconds++);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  String get _formattedDuration {
    final minutes = (_callSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_callSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final conversation =
        ModalRoute.of(context)?.settings.arguments as ConversationModel?;

    final doctorName = conversation?.doctorName ?? 'Dr. Randy Wigham';
    final speciality = conversation?.speciality ?? 'General Practitioner';
    final doctorImage = conversation?.imagePath ?? PngImages.femaleBanner;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ── Doctor Full-Screen Video Background ──────────────────────
          Image.asset(
            doctorImage,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              color: const Color(0xFF1E293B),
              child: Center(
                child: Icon(
                  Icons.person,
                  size: 100.r,
                  color: AppColors.subtleText,
                ),
              ),
            ),
          ),

          // Subtle gradient overlay top and bottom for controls contrast
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.6),
                    Colors.transparent,
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.75),
                  ],
                  stops: const [0.0, 0.2, 0.7, 1.0],
                ),
              ),
            ),
          ),

          // ── Top Header & Navigation ────────────────────────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                child: Row(
                  children: [
                    _RoundIconButton(
                      icon: Icons.arrow_back_ios_new_rounded,
                      onTap: () => Navigator.of(context).pop(),
                    ),
                    const Spacer(),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 8.r,
                            height: 8.r,
                            decoration: const BoxDecoration(
                              color: Color(0xFF22C55E),
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 6.w),
                          Text(
                            _formattedDuration,
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Picture-in-Picture (User Camera Preview) ───────────────
          Positioned(
            top: 100.h,
            right: 16.w,
            child: ClipRRect(
              borderRadius: AppRadius.border16,
              child: Container(
                width: 100.w,
                height: 140.h,
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  border: Border.all(color: Colors.white24, width: 2),
                  borderRadius: AppRadius.border16,
                ),
                child: _isVideoOff
                    ? Center(
                        child: Icon(
                          Icons.videocam_off,
                          color: Colors.white54,
                          size: 28.r,
                        ),
                      )
                    : Image.asset(
                        PngImages.doctorImage,
                        fit: BoxFit.cover,
                      ),
              ),
            ),
          ),

          // ── Doctor Info & Bottom Controls ──────────────────────────
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.only(
                  left: 20.w,
                  right: 20.w,
                  bottom: 24.h,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Doctor Name and Speciality Overlay
                    Text(
                      doctorName,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      speciality,
                      style: GoogleFonts.inter(
                        color: Colors.white70,
                        fontSize: 13.sp,
                      ),
                    ),
                    SizedBox(height: 32.h),

                    // Call Controls Action Bar
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // Speaker Toggle
                        _CallControlButton(
                          icon: _isSpeakerOn
                              ? Icons.volume_up_rounded
                              : Icons.volume_off_rounded,
                          isActive: _isSpeakerOn,
                          onTap: () =>
                              setState(() => _isSpeakerOn = !_isSpeakerOn),
                        ),

                        // Video Toggle
                        _CallControlButton(
                          icon: _isVideoOff
                              ? Icons.videocam_off_rounded
                              : Icons.videocam_rounded,
                          isActive: !_isVideoOff,
                          onTap: () =>
                              setState(() => _isVideoOff = !_isVideoOff),
                        ),

                        // Mic Toggle
                        _CallControlButton(
                          icon: _isMuted
                              ? Icons.mic_off_rounded
                              : Icons.mic_rounded,
                          isActive: !_isMuted,
                          onTap: () => setState(() => _isMuted = !_isMuted),
                        ),

                        // End Call Button
                        GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          child: Container(
                            width: 56.r,
                            height: 56.r,
                            decoration: const BoxDecoration(
                              color: Color(0xFFFF4D4F),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x66FF4D4F),
                                  blurRadius: 16,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.call_end_rounded,
                              color: Colors.white,
                              size: 26.r,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40.r,
        height: 40.r,
        decoration: const BoxDecoration(
          color: Colors.black38,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 18.r),
      ),
    );
  }
}

class _CallControlButton extends StatelessWidget {
  const _CallControlButton({
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 50.r,
        height: 50.r,
        decoration: BoxDecoration(
          color: isActive ? Colors.white24 : Colors.white10,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: isActive ? Colors.white : Colors.white38,
          size: 22.r,
        ),
      ),
    );
  }
}
