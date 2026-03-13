import 'package:equatable/equatable.dart';

abstract class ChatListEvent extends Equatable {
  const ChatListEvent();
  @override
  List<Object?> get props => [];
}

class ChatListLoaded extends ChatListEvent {
  const ChatListLoaded();
}

class ChatListRefreshed extends ChatListEvent {
  const ChatListRefreshed();
}
