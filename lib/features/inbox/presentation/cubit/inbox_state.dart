import 'package:doctorhub_app/features/inbox/data/models/conversation_model.dart';

/// Immutable state for the Inbox screen.
class InboxState {
  const InboxState({
    required this.conversations,
    this.searchQuery = '',
  });

  final List<ConversationModel> conversations;

  /// Active search query; empty string means no filter applied.
  final String searchQuery;

  /// Returns conversations filtered by [searchQuery] (case-insensitive).
  List<ConversationModel> get filtered {
    if (searchQuery.isEmpty) return conversations;
    final q = searchQuery.toLowerCase();
    return conversations
        .where(
          (c) =>
              c.doctorName.toLowerCase().contains(q) ||
              c.speciality.toLowerCase().contains(q),
        )
        .toList();
  }

  InboxState copyWith({
    List<ConversationModel>? conversations,
    String? searchQuery,
  }) {
    return InboxState(
      conversations: conversations ?? this.conversations,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}
