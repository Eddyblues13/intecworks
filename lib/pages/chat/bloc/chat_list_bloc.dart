import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/chat_api.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'chat_list_event.dart';
import 'chat_list_state.dart';

class ChatListBloc extends Bloc<ChatListEvent, ChatListState> {
  ChatListBloc() : super(const ChatListState()) {
    on<ChatListLoaded>(_onLoaded);
    on<ChatListRefreshed>(_onRefreshed);
  }

  Future<void> _onLoaded(
    ChatListLoaded event,
    Emitter<ChatListState> emit,
  ) async {
    emit(state.copyWith(status: ChatListStatus.loading));
    try {
      final json = await ChatAPI.getConversations();
      final conversations = json
          .whereType<Map<String, dynamic>>()
          .map((e) => ChatThread.fromJson(e))
          .toList();

      emit(
        state.copyWith(
          status: ChatListStatus.loaded,
          conversations: conversations,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ChatListStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onRefreshed(
    ChatListRefreshed event,
    Emitter<ChatListState> emit,
  ) async {
    add(const ChatListLoaded());
  }
}
