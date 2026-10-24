import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/app_radius.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/features/inbox/data/inbox_mock_data.dart';
import 'package:doctorhub_app/features/inbox/data/models/conversation_model.dart';
import 'package:doctorhub_app/features/inbox/presentation/widgets/doctor_contact_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Create New Message screen — filterable doctor contact list.
///
/// Tapping a doctor opens a new chat thread via [Routes.chat].
/// Stateful only for local search controller; no Cubit needed.
class CreateMessagePage extends StatefulWidget {
  const CreateMessagePage({super.key});

  @override
  State<CreateMessagePage> createState() => _CreateMessagePageState();
}

class _CreateMessagePageState extends State<CreateMessagePage> {
  final _searchController = TextEditingController();
  List<ConversationModel> _filtered = InboxMockData.doctorContacts;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearch);
  }

  void _onSearch() {
    final q = _searchController.text.toLowerCase();
    setState(() {
      _filtered = q.isEmpty
          ? InboxMockData.doctorContacts
          : InboxMockData.doctorContacts
                .where(
                  (d) =>
                      d.doctorName.toLowerCase().contains(q) ||
                      d.speciality.toLowerCase().contains(q),
                )
                .toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      appBar: _CreateMessageAppBar(),
      body: Column(
        children: [
          // ── Search field ─────────────────────────────────────────────────
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.s16,
              vertical: AppSpacing.s12,
            ),
            child: _SearchField(controller: _searchController),
          ),

          // ── "Suggested" label ────────────────────────────────────────────
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.s16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Suggested',
                style: TextStyles.font14DarkBlueMedium.copyWith(
                  fontSize: 13.sp,
                  color: AppColors.subtleText,
                ),
              ),
            ),
          ),
          SizedBox(height: AppSpacing.s8),

          // ── Doctor list ──────────────────────────────────────────────────
          Expanded(
            child: _filtered.isEmpty
                ? _EmptySearch(query: _searchController.text)
                : ListView.builder(
                    itemCount: _filtered.length,
                    itemBuilder: (context, i) => DoctorContactTile(
                      contact: _filtered[i],
                      onTap: () => Navigator.of(
                        context,
                      ).pushNamed(Routes.chat, arguments: _filtered[i]),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

// ── Private sub-widgets ───────────────────────────────────────────────────────

class _CreateMessageAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  @override
  Size get preferredSize => Size.fromHeight(56.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      elevation: 0,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 18.r,
          color: AppColors.textPrimary,
        ),
        onPressed: () => Navigator.of(context).pop(),
      ),
      centerTitle: true,
      title: Text(
        'Create New Message',
        style: TextStyles.font14DarkBlueMedium.copyWith(fontSize: 16.sp),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.controller});
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46.h,
      decoration: BoxDecoration(
        color: AppColors.inputFillColor,
        borderRadius: AppRadius.border16,
        border: Border.all(color: AppColors.inputBorderColor),
      ),
      child: TextField(
        controller: controller,
        style: GoogleFonts.inter(fontSize: 13.sp, color: AppColors.textPrimary),
        decoration: InputDecoration(
          hintText: 'Search doctors…',
          hintStyle: GoogleFonts.inter(
            fontSize: 13.sp,
            color: AppColors.subtleText,
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            size: 20.r,
            color: AppColors.subtleText,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 13.h),
          isDense: true,
        ),
      ),
    );
  }
}

class _EmptySearch extends StatelessWidget {
  const _EmptySearch({required this.query});
  final String query;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'No doctors found for "$query"',
        style: GoogleFonts.inter(fontSize: 13.sp, color: AppColors.subtleText),
      ),
    );
  }
}
