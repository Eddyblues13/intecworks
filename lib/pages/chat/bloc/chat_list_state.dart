import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

enum ChatListStatus { initial, loading, loaded, error }

class ChatListState extends Equatable {
  final ChatListStatus status;
  final List<ChatThread> conversations;
  final String? errorMessage;

  const ChatListState({
    this.status = ChatListStatus.initial,
    this.conversations = const [],
    this.errorMessage,
  });

  int get totalUnread => conversations.fold(0, (sum, c) => sum + c.unreadCount);

  ChatListState copyWith({
    ChatListStatus? status,
    List<ChatThread>? conversations,
    String? errorMessage,
  }) {
    return ChatListState(
      status: status ?? this.status,
      conversations: conversations ?? this.conversations,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, conversations, errorMessage];
}
