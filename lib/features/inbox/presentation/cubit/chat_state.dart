import 'package:doctorhub_app/features/inbox/data/models/message_model.dart';

/// Immutable state for a single chat conversation.
class ChatState {
  const ChatState({
    required this.conversationId,
    required this.messages,
    this.isGalleryOpen = false,
    this.selectedImageIndices = const [],
  });

  final String conversationId;
  final List<MessageModel> messages;

  /// Whether the inline gallery panel is visible above the input bar.
  final bool isGalleryOpen;

  /// Indices into [InboxMockData.galleryImages] that the user has ticked.
  final List<int> selectedImageIndices;

  ChatState copyWith({
    String? conversationId,
    List<MessageModel>? messages,
    bool? isGalleryOpen,
    List<int>? selectedImageIndices,
  }) {
    return ChatState(
      conversationId: conversationId ?? this.conversationId,
      messages: messages ?? this.messages,
      isGalleryOpen: isGalleryOpen ?? this.isGalleryOpen,
      selectedImageIndices: selectedImageIndices ?? this.selectedImageIndices,
    );
  }
}
