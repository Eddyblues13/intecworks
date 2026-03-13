import 'package:equatable/equatable.dart';

abstract class ChatConversationEvent extends Equatable {
  const ChatConversationEvent();
  @override
  List<Object?> get props => [];
}

class ChatConversationLoaded extends ChatConversationEvent {
  final String conversationId;
  const ChatConversationLoaded(this.conversationId);
  @override
  List<Object?> get props => [conversationId];
}

class ChatConversationRefreshed extends ChatConversationEvent {
  final String conversationId;
  const ChatConversationRefreshed(this.conversationId);
  @override
  List<Object?> get props => [conversationId];
}

class ChatMessageSent extends ChatConversationEvent {
  final String conversationId;
  final String content;
  final String type;
  final List<String>? attachments;

  const ChatMessageSent({
    required this.conversationId,
    required this.content,
    this.type = 'text',
    this.attachments,
  });

  @override
  List<Object?> get props => [conversationId, content, type];
}

class ChatMessageFlagged extends ChatConversationEvent {
  final String messageId;
  const ChatMessageFlagged(this.messageId);
  @override
  List<Object?> get props => [messageId];
}
