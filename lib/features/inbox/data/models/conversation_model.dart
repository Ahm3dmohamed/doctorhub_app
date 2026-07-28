/// Represents a single conversation thread in the Inbox.
class ConversationModel {
  const ConversationModel({
    required this.id,
    required this.doctorName,
    required this.speciality,
    required this.imagePath,
    required this.lastMessage,
    required this.lastMessageTime,
    this.unreadCount = 0,
    this.isOnline = false,
  });

  final String id;
  final String doctorName;
  final String speciality;

  /// Asset path (local) or network URL for the doctor avatar.
  final String imagePath;

  final String lastMessage;
  final String lastMessageTime;
  final int unreadCount;
  final bool isOnline;

  ConversationModel copyWith({
    String? id,
    String? doctorName,
    String? speciality,
    String? imagePath,
    String? lastMessage,
    String? lastMessageTime,
    int? unreadCount,
    bool? isOnline,
  }) {
    return ConversationModel(
      id: id ?? this.id,
      doctorName: doctorName ?? this.doctorName,
      speciality: speciality ?? this.speciality,
      imagePath: imagePath ?? this.imagePath,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
      unreadCount: unreadCount ?? this.unreadCount,
      isOnline: isOnline ?? this.isOnline,
    );
  }
}
