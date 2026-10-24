import 'package:doctorhub_app/features/inbox/data/inbox_mock_data.dart';
import 'package:doctorhub_app/features/inbox/data/models/message_model.dart';
import 'package:doctorhub_app/features/inbox/presentation/cubit/chat_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Cubit for a single chat conversation — manages message list,
/// gallery panel visibility, and image selection.
class ChatCubit extends Cubit<ChatState> {
  ChatCubit({
    required String conversationId,
    required List<MessageModel> initialMessages,
  }) : super(
         ChatState(conversationId: conversationId, messages: initialMessages),
       );

  // ── Messaging ─────────────────────────────────────────────────────────────

  void sendTextMessage(String text) {
    if (text.trim().isEmpty) return;
    final message = MessageModel(
      id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
      senderId: 'me',
      timestamp: DateTime.now(),
      isMe: true,
      type: MessageType.text,
      text: text.trim(),
    );
    emit(state.copyWith(messages: [...state.messages, message]));
  }

  void sendImageMessage(List<String> imageUrls) {
    if (imageUrls.isEmpty) return;
    final message = MessageModel(
      id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
      senderId: 'me',
      timestamp: DateTime.now(),
      isMe: true,
      type: MessageType.images,
      imageUrls: imageUrls,
    );
    emit(
      state.copyWith(
        messages: [...state.messages, message],
        isGalleryOpen: false,
        selectedImageIndices: [],
      ),
    );
  }

  void sendFileMessage({required String fileName, required String fileSize}) {
    final message = MessageModel(
      id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
      senderId: 'me',
      timestamp: DateTime.now(),
      isMe: true,
      type: MessageType.file,
      fileName: fileName,
      fileSize: fileSize,
    );
    emit(state.copyWith(messages: [...state.messages, message]));
  }

  // ── Gallery panel ─────────────────────────────────────────────────────────

  void toggleGallery() {
    emit(
      state.copyWith(
        isGalleryOpen: !state.isGalleryOpen,
        selectedImageIndices: [],
      ),
    );
  }

  void closeGallery() {
    emit(state.copyWith(isGalleryOpen: false, selectedImageIndices: []));
  }

  void toggleImageSelection(int index) {
    final selected = List<int>.from(state.selectedImageIndices);
    if (selected.contains(index)) {
      selected.remove(index);
    } else {
      selected.add(index);
    }
    emit(state.copyWith(selectedImageIndices: selected));
  }

  void sendSelectedImages() {
    final urls = state.selectedImageIndices
        .map((i) => InboxMockData.galleryImages[i])
        .toList();
    sendImageMessage(urls);
  }
}
