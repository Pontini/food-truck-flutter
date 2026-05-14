
import '../../domain/entity/message.dart';

sealed class ChatState {
  const ChatState();
}

class ChatInitial extends ChatState {
  const ChatInitial();
}

class ChatLoading extends ChatState {
  const ChatLoading();
}

class ChatSuccess extends ChatState {
  final List<Message> messages;

  const ChatSuccess(this.messages);
}

class ChatError extends ChatState {
  final String message;

  const ChatError(this.message);
}
