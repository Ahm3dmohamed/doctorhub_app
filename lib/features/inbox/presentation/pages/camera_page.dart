import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Full-screen mocked camera viewfinder.
///
/// No native camera plugin is used — the UI matches the screenshot design
/// and is ready to be wired to `camera` package when native permissions
/// are configured.
class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> with TickerProviderStateMixin {
  bool _isFlashOn = false;
  bool _isFrontCamera = false;
  bool _isVideoMode = false;
  bool _isCapturing = false;

  late final AnimationController _captureAnim;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    _captureAnim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
      lowerBound: 0.9,
      upperBound: 1.0,
      value: 1.0,
    );
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    _captureAnim.dispose();
    super.dispose();
  }

  Future<void> _onCapture() async {
    setState(() => _isCapturing = true);
    await _captureAnim.reverse();
    await _captureAnim.forward();
    setState(() => _isCapturing = false);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ── Mocked viewfinder ──────────────────────────────────────────
          _MockViewfinder(isFront: _isFrontCamera),

          // ── Top controls row ───────────────────────────────────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Close
                    _CircleControl(
                      icon: Icons.close_rounded,
                      onTap: () => Navigator.of(context).pop(),
                    ),
                    // Flash
                    _CircleControl(
                      icon: _isFlashOn
                          ? Icons.flash_on_rounded
                          : Icons.flash_off_rounded,
                      onTap: () => setState(() => _isFlashOn = !_isFlashOn),
                    ),
                    // Flip
                    _CircleControl(
                      icon: Icons.flip_camera_ios_outlined,
                      onTap: () =>
                          setState(() => _isFrontCamera = !_isFrontCamera),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Grid overlay hint ──────────────────────────────────────────
          const _GridLines(),

          // ── Bottom controls ────────────────────────────────────────────
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Mode tabs
                  _ModeSelector(
                    isVideoMode: _isVideoMode,
                    onChanged: (v) => setState(() => _isVideoMode = v),
                  ),
                  SizedBox(height: 24.h),

                  // Capture row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Last photo thumbnail placeholder
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8.r),
                        child: Container(
                          width: 48.r,
                          height: 48.r,
                          color: Colors.white24,
                          child: Icon(
                            Icons.photo_outlined,
                            color: Colors.white60,
                            size: 24.r,
                          ),
                        ),
                      ),

                      // Shutter button
                      ScaleTransition(
                        scale: _captureAnim,
                        child: GestureDetector(
                          onTap: _onCapture,
                          child: _ShutterButton(isVideo: _isVideoMode),
                        ),
                      ),

                      // Flip camera
                      GestureDetector(
                        onTap: () =>
                            setState(() => _isFrontCamera = !_isFrontCamera),
                        child: Container(
                          width: 48.r,
                          height: 48.r,
                          decoration: const BoxDecoration(
                            color: Colors.white24,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.flip_camera_ios_outlined,
                            color: Colors.white,
                            size: 24.r,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 32.h),
                ],
              ),
            ),
          ),

          // ── Capture flash overlay ──────────────────────────────────────
          if (_isCapturing)
            Container(color: Colors.white.withValues(alpha: 0.5)),
        ],
      ),
    );
  }
}

// ── Private sub-widgets ───────────────────────────────────────────────────────

class _MockViewfinder extends StatelessWidget {
  const _MockViewfinder({required this.isFront});
  final bool isFront;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: Color(0xFF1A1A2E)),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.camera_alt_outlined, size: 72.r, color: Colors.white12),
            SizedBox(height: 16.h),
            Text(
              isFront ? 'Front Camera' : 'Back Camera',
              style: GoogleFonts.inter(fontSize: 14.sp, color: Colors.white30),
            ),
          ],
        ),
      ),
    );
  }
}

class _GridLines extends StatelessWidget {
  const _GridLines();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _GridPainter());
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.12)
      ..strokeWidth = 0.5;
    // 2 vertical lines (rule of thirds)
    for (int i = 1; i <= 2; i++) {
      final x = size.width * i / 3;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    // 2 horizontal lines
    for (int i = 1; i <= 2; i++) {
      final y = size.height * i / 3;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}

class _CircleControl extends StatelessWidget {
  const _CircleControl({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40.r,
        height: 40.r,
        decoration: BoxDecoration(
          color: Colors.black45,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 20.r),
      ),
    );
  }
}

class _ShutterButton extends StatelessWidget {
  const _ShutterButton({required this.isVideo});
  final bool isVideo;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72.r,
      height: 72.r,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 3),
      ),
      child: Center(
        child: Container(
          width: 58.r,
          height: 58.r,
          decoration: BoxDecoration(
            color: isVideo ? const Color(0xFFFF4D4F) : Colors.white,
            shape: isVideo ? BoxShape.rectangle : BoxShape.circle,
            borderRadius: isVideo ? BorderRadius.circular(6.r) : null,
          ),
        ),
      ),
    );
  }
}

class _ModeSelector extends StatelessWidget {
  const _ModeSelector({required this.isVideoMode, required this.onChanged});
  final bool isVideoMode;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _ModeTab(
          label: 'Photo',
          isSelected: !isVideoMode,
          onTap: () => onChanged(false),
        ),
        SizedBox(width: 4.w),
        _ModeTab(
          label: 'Video',
          isSelected: isVideoMode,
          onTap: () => onChanged(true),
        ),
      ],
    );
  }
}

class _ModeTab extends StatelessWidget {
  const _ModeTab({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 13.sp,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            color: isSelected ? Colors.black : Colors.white70,
          ),
        ),
      ),
    );
  }
}
