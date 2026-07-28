import 'package:doctorhub_app/features/inbox/data/inbox_mock_data.dart';
import 'package:doctorhub_app/features/inbox/presentation/cubit/inbox_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Cubit for the Inbox screen — manages conversation list and search filter.
class InboxCubit extends Cubit<InboxState> {
  InboxCubit()
      : super(
          const InboxState(conversations: InboxMockData.conversations),
        );

  // ── Search ───────────────────────────────────────────────────────────────────

  void updateSearch(String query) {
    emit(state.copyWith(searchQuery: query));
  }

  void clearSearch() {
    emit(state.copyWith(searchQuery: ''));
  }
}
