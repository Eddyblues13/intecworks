import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

enum ChatConversationStatus { initial, loading, loaded, sending, error }

class ChatConversationState extends Equatable {
  final ChatConversationStatus status;
  final List<ChatMessage> messages;
  final ChatThread? thread;
  final String? errorMessage;

  const ChatConversationState({
    this.status = ChatConversationStatus.initial,
    this.messages = const [],
    this.thread,
    this.errorMessage,
  });

  ChatConversationState copyWith({
    ChatConversationStatus? status,
    List<ChatMessage>? messages,
    ChatThread? thread,
    String? errorMessage,
  }) {
    return ChatConversationState(
      status: status ?? this.status,
      messages: messages ?? this.messages,
      thread: thread ?? this.thread,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, messages, thread, errorMessage];
}
