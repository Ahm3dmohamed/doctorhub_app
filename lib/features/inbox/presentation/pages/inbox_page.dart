import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/core/widgets/app_search_bar.dart';
import 'package:doctorhub_app/features/inbox/data/models/conversation_model.dart';
import 'package:doctorhub_app/features/inbox/presentation/cubit/inbox_cubit.dart';
import 'package:doctorhub_app/features/inbox/presentation/cubit/inbox_state.dart';
import 'package:doctorhub_app/features/inbox/presentation/widgets/conversation_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Inbox screen — searchable conversation thread list.
///
/// Owns and provides [InboxCubit]. Navigates to [Routes.createMessage]
/// via the FAB and to [Routes.chat] on tile tap.
class InboxPage extends StatelessWidget {
  const InboxPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => InboxCubit(),
      child: const _InboxView(),
    );
  }
}

class _InboxView extends StatefulWidget {
  const _InboxView();

  @override
  State<_InboxView> createState() => _InboxViewState();
}

class _InboxViewState extends State<_InboxView> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      appBar: _InboxAppBar(),
      body: Column(
        children: [
          // ── Search bar ───────────────────────────────────────────────────
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.s16,
              vertical: AppSpacing.s12,
            ),
            child: AppSearchBar(
              controller: _searchController,
              hintText: 'Search messages…',
              onChanged: (q) => context.read<InboxCubit>().updateSearch(q),
            ),
          ),

          // ── Conversation list ────────────────────────────────────────────
          Expanded(
            child: BlocBuilder<InboxCubit, InboxState>(
              builder: (context, state) {
                final list = state.filtered;
                if (list.isEmpty) {
                  return _EmptyState(query: state.searchQuery);
                }
                return ListView.separated(
                  padding: EdgeInsets.only(bottom: AppSpacing.s40),
                  itemCount: list.length,
                  separatorBuilder: (_, __) => Divider(
                    height: 1,
                    // indent aligns divider past avatar + gap
                    indent: AppSpacing.s16 + 52 + AppSpacing.s12,
                    color: AppColors.inputBorderColor,
                  ),
                  itemBuilder: (context, i) => ConversationTile(
                    conversation: list[i],
                    onTap: () => _openChat(context, list[i]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: _NewMessageFab(),
    );
  }

  void _openChat(BuildContext context, ConversationModel conv) {
    Navigator.of(context).pushNamed(Routes.chat, arguments: conv);
  }
}

// ── Private sub-widgets ───────────────────────────────────────────────────────

class _InboxAppBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  Size get preferredSize => Size.fromHeight(56.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      elevation: 0,
      centerTitle: false,
      titleSpacing: AppSpacing.s16,
      title: Text(
        'Messages',
        style: TextStyles.font24BlackBold.copyWith(fontSize: 20.sp),
      ),
    );
  }
}

class _NewMessageFab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () => Navigator.of(context).pushNamed(Routes.createMessage),
      backgroundColor: AppColors.primaryColor,
      elevation: 4,
      child: Icon(Icons.edit_outlined, color: Colors.white, size: 22.r),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.query});
  final String query;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.chat_bubble_outline_rounded,
            size: 56.r,
            color: AppColors.inputBorderColor,
          ),
          SizedBox(height: AppSpacing.s16),
          Text(
            query.isEmpty ? 'No messages yet' : 'No results for "$query"',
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
