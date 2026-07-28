/// Discriminated-union type for message content.
enum MessageType { text, images, file }

/// Represents a single message in a chat conversation.
class MessageModel {
  const MessageModel({
    required this.id,
    required this.senderId,
    required this.timestamp,
    required this.isMe,
    required this.type,
    this.text,
    this.imageUrls = const [],
    this.fileName,
    this.fileSize,
  });

  final String id;
  final String senderId;
  final DateTime timestamp;

  /// `true` when this message was sent by the current user.
  final bool isMe;

  final MessageType type;

  // ── Type-specific payload ─────────────────────────────────────────────────

  /// Non-null when [type] == [MessageType.text].
  final String? text;

  /// Non-empty when [type] == [MessageType.images].
  final List<String> imageUrls;

  /// Non-null when [type] == [MessageType.file].
  final String? fileName;

  /// Human-readable size string, e.g. "2.4 MB".
  final String? fileSize;
}
