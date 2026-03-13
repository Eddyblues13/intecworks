import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/chat_api.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'chat_conversation_event.dart';
import 'chat_conversation_state.dart';

class ChatConversationBloc
    extends Bloc<ChatConversationEvent, ChatConversationState> {
  ChatConversationBloc() : super(const ChatConversationState()) {
    on<ChatConversationLoaded>(_onLoaded);
    on<ChatConversationRefreshed>(_onRefreshed);
    on<ChatMessageSent>(_onMessageSent);
    on<ChatMessageFlagged>(_onFlagged);
  }

  Future<void> _onLoaded(
    ChatConversationLoaded event,
    Emitter<ChatConversationState> emit,
  ) async {
    emit(state.copyWith(status: ChatConversationStatus.loading));
    try {
      final json = await ChatAPI.getMessages(event.conversationId);
      final messages = json
          .whereType<Map<String, dynamic>>()
          .map((e) => ChatMessage.fromJson(e))
          .toList();

      // Mark as read
      ChatAPI.markAsRead(event.conversationId);

      emit(
        state.copyWith(
          status: ChatConversationStatus.loaded,
          messages: messages,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ChatConversationStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onRefreshed(
    ChatConversationRefreshed event,
    Emitter<ChatConversationState> emit,
  ) async {
    add(ChatConversationLoaded(event.conversationId));
  }

  Future<void> _onMessageSent(
    ChatMessageSent event,
    Emitter<ChatConversationState> emit,
  ) async {
    emit(state.copyWith(status: ChatConversationStatus.sending));
    try {
      final json = await ChatAPI.sendMessage(
        conversationId: event.conversationId,
        content: event.content,
        type: event.type,
        attachments: event.attachments,
      );

      final newMsg = ChatMessage.fromJson(json);
      emit(
        state.copyWith(
          status: ChatConversationStatus.loaded,
          messages: [...state.messages, newMsg],
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ChatConversationStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onFlagged(
    ChatMessageFlagged event,
    Emitter<ChatConversationState> emit,
  ) async {
    try {
      await ChatAPI.flagMessage(event.messageId);
    } catch (_) {
      // silent fail for flagging
    }
  }
}
