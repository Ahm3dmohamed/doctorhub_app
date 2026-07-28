import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/core/themes/app_spacing.dart';
import 'package:doctorhub_app/core/themes/colors.dart';
import 'package:doctorhub_app/core/themes/styles.dart';
import 'package:doctorhub_app/core/widgets/app_avatar.dart';
import 'package:doctorhub_app/features/inbox/data/inbox_mock_data.dart';
import 'package:doctorhub_app/features/inbox/data/models/conversation_model.dart';
import 'package:doctorhub_app/features/inbox/presentation/cubit/chat_cubit.dart';
import 'package:doctorhub_app/features/inbox/presentation/cubit/chat_state.dart';
import 'package:doctorhub_app/features/inbox/presentation/widgets/chat_input_bar.dart';
import 'package:doctorhub_app/features/inbox/presentation/widgets/gallery_grid.dart';
import 'package:doctorhub_app/features/inbox/presentation/widgets/message_bubble.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Full chat thread screen.
///
/// Receives a [ConversationModel] via route arguments and provides
/// its own [ChatCubit]. Handles the inline gallery panel, keyboard
/// avoidance, and navigation to Camera and Video Call.
class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    final conv =
        ModalRoute.of(context)!.settings.arguments as ConversationModel;

    // Seed messages from mock data for the primary conversation;
    // for other conversations start with an empty thread.
    final initialMessages = conv.id == 'conv_1'
        ? InboxMockData.randyWighamMessages
        : [];

    return BlocProvider(
      create: (_) => ChatCubit(
        conversationId: conv.id,
        initialMessages: List.from(initialMessages),
      ),
      child: _ChatView(conversation: conv),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────

class _ChatView extends StatefulWidget {
  const _ChatView({required this.conversation});
  final ConversationModel conversation;

  @override
  State<_ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<_ChatView> {
  final _scrollController = ScrollController();
  final _inputFocus = FocusNode();

  @override
  void dispose() {
    _scrollController.dispose();
    _inputFocus.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      appBar: _ChatAppBar(conversation: widget.conversation),
      body: Column(
        children: [
          // ── Message list ───────────────────────────────────────────────
          Expanded(
            child: BlocConsumer<ChatCubit, ChatState>(
              listenWhen: (prev, curr) =>
                  prev.messages.length != curr.messages.length,
              listener: (_, __) => _scrollToBottom(),
              builder: (context, state) {
                if (state.messages.isEmpty) {
                  return const _EmptyChatHint();
                }
                return GestureDetector(
                  onTap: () => _inputFocus.unfocus(),
                  child: ListView.builder(
                    controller: _scrollController,
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.s16,
                      vertical: AppSpacing.s12,
                    ),
                    itemCount: state.messages.length,
                    itemBuilder: (_, i) => Padding(
                      padding: EdgeInsets.only(bottom: AppSpacing.s12),
                      child: MessageBubble(message: state.messages[i]),
                    ),
                  ),
                );
              },
            ),
          ),

          // ── Inline gallery panel (animated slide-up) ───────────────────
          BlocBuilder<ChatCubit, ChatState>(
            buildWhen: (prev, curr) =>
                prev.isGalleryOpen != curr.isGalleryOpen ||
                prev.selectedImageIndices != curr.selectedImageIndices,
            builder: (context, state) {
              return AnimatedCrossFade(
                duration: const Duration(milliseconds: 250),
                crossFadeState: state.isGalleryOpen
                    ? CrossFadeState.showFirst
                    : CrossFadeState.showSecond,
                firstChild: _InlineGalleryPanel(state: state),
                secondChild: const SizedBox.shrink(),
              );
            },
          ),

          // ── Input bar ──────────────────────────────────────────────────
          ChatInputBar(
            focusNode: _inputFocus,
            onSend: (text) => context.read<ChatCubit>().sendTextMessage(text),
            onGallery: () {
              _inputFocus.unfocus();
              context.read<ChatCubit>().toggleGallery();
            },
            onCamera: () {
              _inputFocus.unfocus();
              Navigator.of(context).pushNamed(Routes.camera);
            },
            onAttachment: () =>
                Navigator.of(context).pushNamed(Routes.mediaGallery),
          ),
        ],
      ),
    );
  }
}

// ── Private sub-widgets ───────────────────────────────────────────────────────

class _ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _ChatAppBar({required this.conversation});
  final ConversationModel conversation;

  @override
  Size get preferredSize => Size.fromHeight(60.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      elevation: 0.5,
      shadowColor: AppColors.inputBorderColor,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 18.r,
          color: AppColors.textPrimary,
        ),
        onPressed: () => Navigator.of(context).pop(),
      ),
      title: Row(
        children: [
          AppAvatar(
            imagePath: conversation.imagePath,
            size: 36,
            isOnline: conversation.isOnline,
          ),
          SizedBox(width: AppSpacing.s10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  conversation.doctorName,
                  style: TextStyles.font14DarkBlueMedium.copyWith(
                    fontSize: 14.sp,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  conversation.speciality,
                  style: GoogleFonts.inter(
                    fontSize: 11.sp,
                    color: AppColors.subtleText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        // Video call button
        IconButton(
          icon: Icon(
            Icons.videocam_outlined,
            size: 24.r,
            color: AppColors.primaryColor,
          ),
          onPressed: () => Navigator.of(
            context,
          ).pushNamed(Routes.videoCall, arguments: conversation),
        ),
        IconButton(
          icon: Icon(
            Icons.more_vert_rounded,
            size: 22.r,
            color: AppColors.subtleText,
          ),
          onPressed: () {},
        ),
      ],
    );
  }
}

class _EmptyChatHint extends StatelessWidget {
  const _EmptyChatHint();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.waving_hand_outlined,
            size: 48.r,
            color: AppColors.primaryColor.withValues(alpha: 0.4),
          ),
          SizedBox(height: AppSpacing.s12),
          Text(
            'Say hello 👋',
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

/// Inline gallery panel that slides up above the input bar.
class _InlineGalleryPanel extends StatelessWidget {
  const _InlineGalleryPanel({required this.state});
  final ChatState state;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 280.h,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.inputBorderColor)),
      ),
      child: Column(
        children: [
          // Panel header
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.s16,
              vertical: AppSpacing.s8,
            ),
            child: Row(
              children: [
                Text(
                  'Gallery',
                  style: TextStyles.font14DarkBlueMedium.copyWith(
                    fontSize: 13.sp,
                  ),
                ),
                const Spacer(),
                // "Full Gallery" link
                GestureDetector(
                  onTap: () =>
                      Navigator.of(context).pushNamed(Routes.mediaGallery),
                  child: Text(
                    'See all',
                    style: GoogleFonts.inter(
                      fontSize: 12.sp,
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Grid
          Expanded(
            child: SingleChildScrollView(
              child: GalleryGrid(
                imagePaths: InboxMockData.galleryImages,
                selectedIndices: state.selectedImageIndices,
                onToggle: (i) =>
                    context.read<ChatCubit>().toggleImageSelection(i),
              ),
            ),
          ),

          // Send selected button
          if (state.selectedImageIndices.isNotEmpty)
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.s16,
                vertical: AppSpacing.s8,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 44.h,
                child: ElevatedButton(
                  onPressed: () =>
                      context.read<ChatCubit>().sendSelectedImages(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22.r),
                    ),
                  ),
                  child: Text(
                    'Send ${state.selectedImageIndices.length} image(s)',
                    style: GoogleFonts.inter(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
