import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/features/inbox/data/inbox_mock_data.dart';
import 'package:doctorhub_app/features/inbox/presentation/widgets/gallery_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Full-screen Media Gallery / file picker page.
///
/// Three tabs: Gallery · Document · Recent.
/// Reuses [GalleryGrid] for the image grid.
/// Stateful-only for local tab + selection management — no Cubit needed.
class MediaGalleryPage extends StatefulWidget {
  const MediaGalleryPage({super.key});

  @override
  State<MediaGalleryPage> createState() => _MediaGalleryPageState();
}

class _MediaGalleryPageState extends State<MediaGalleryPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final List<int> _selected = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _toggleImage(int i) {
    setState(() {
      _selected.contains(i) ? _selected.remove(i) : _selected.add(i);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      appBar: _GalleryAppBar(tabController: _tabController),
      body: TabBarView(
        controller: _tabController,
        children: [
          // ── Gallery tab ──────────────────────────────────────────────
          SingleChildScrollView(
            child: Column(
              children: [
                GalleryGrid(
                  imagePaths: InboxMockData.galleryImages,
                  selectedIndices: _selected,
                  onToggle: _toggleImage,
                ),
                SizedBox(height: 80.h), // room for FAB
              ],
            ),
          ),

          // ── Document tab ─────────────────────────────────────────────
          _DocumentTab(),

          // ── Recent tab ───────────────────────────────────────────────
          _RecentTab(),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: _selected.isNotEmpty
          ? _SendFab(
              count: _selected.length,
              onSend: () => Navigator.of(context).pop(_selected),
            )
          : null,
    );
  }
}

// ── Private sub-widgets ───────────────────────────────────────────────────────

class _GalleryAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _GalleryAppBar({required this.tabController});
  final TabController tabController;

  @override
  Size get preferredSize => Size.fromHeight(100.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      elevation: 0,
      leading: IconButton(
        icon: Icon(
          Icons.close_rounded,
          size: 22.r,
          color: AppColors.textPrimary,
        ),
        onPressed: () => Navigator.of(context).pop(),
      ),
      centerTitle: true,
      title: Text(
        'Media',
        style: TextStyles.font14DarkBlueMedium.copyWith(fontSize: 16.sp),
      ),
      bottom: TabBar(
        controller: tabController,
        labelColor: AppColors.primaryColor,
        unselectedLabelColor: AppColors.subtleText,
        indicatorColor: AppColors.primaryColor,
        labelStyle: GoogleFonts.inter(
          fontSize: 13.sp,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: GoogleFonts.inter(fontSize: 13.sp),
        tabs: const [
          Tab(text: 'Gallery'),
          Tab(text: 'Document'),
          Tab(text: 'Recent'),
        ],
      ),
    );
  }
}

class _SendFab extends StatelessWidget {
  const _SendFab({required this.count, required this.onSend});
  final int count;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: onSend,
      backgroundColor: AppColors.primaryColor,
      elevation: 4,
      label: Text(
        'Send  $count',
        style: GoogleFonts.inter(
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      icon: Icon(Icons.send_rounded, color: Colors.white, size: 18.r),
    );
  }
}

class _DocumentTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final docs = [
      ('Lab_Results_May2024.pdf', '1.2 MB', Icons.picture_as_pdf_outlined),
      (
        'Blood_Panel_Report_June2024.pdf',
        '2.4 MB',
        Icons.picture_as_pdf_outlined,
      ),
      ('Prescription_Apr2024.docx', '340 KB', Icons.description_outlined),
      ('MRI_Report_Mar2024.pdf', '5.1 MB', Icons.picture_as_pdf_outlined),
      ('Vaccination_Record.pdf', '820 KB', Icons.picture_as_pdf_outlined),
    ];

    return ListView.separated(
      padding: EdgeInsets.all(AppSpacing.s16),
      itemCount: docs.length,
      separatorBuilder: (_, __) =>
          Divider(height: 1, color: AppColors.inputBorderColor),
      itemBuilder: (_, i) {
        final (name, size, icon) = docs[i];
        return ListTile(
          contentPadding: EdgeInsets.symmetric(vertical: AppSpacing.s8),
          leading: Container(
            width: 40.r,
            height: 40.r,
            decoration: BoxDecoration(
              color: const Color(0xFFDEEAFF),
              borderRadius: AppRadius.border8,
            ),
            child: Icon(icon, color: AppColors.primaryColor, size: 22.r),
          ),
          title: Text(
            name,
            style: GoogleFonts.inter(
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
            ),
          ),
          subtitle: Text(
            size,
            style: GoogleFonts.inter(
              fontSize: 11.sp,
              color: AppColors.subtleText,
            ),
          ),
          trailing: Icon(
            Icons.add_circle_outline_rounded,
            color: AppColors.primaryColor,
            size: 22.r,
          ),
        );
      },
    );
  }
}

class _RecentTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.history_rounded,
            size: 48.r,
            color: AppColors.inputBorderColor,
          ),
          SizedBox(height: AppSpacing.s12),
          Text(
            'No recent files',
            style: GoogleFonts.inter(
              fontSize: 14.sp,
              color: AppColors.subtleText,
            ),
          ),
        ],
      ),
    );
  }
}
