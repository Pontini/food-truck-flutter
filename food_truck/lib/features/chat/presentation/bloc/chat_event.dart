
import '../../domain/entity/message.dart';

sealed class ChatEvent {
  const ChatEvent();
}

class ConnectRequested extends ChatEvent {
  final String channelId;

  const ConnectRequested(
    this.channelId,
  );
}

class MessagesUpdated extends ChatEvent {
  final List<Message> messages;

  const MessagesUpdated(this.messages);
}

class SendMessageRequested
    extends ChatEvent {
  final String message;

  const SendMessageRequested(
    this.message,
  );
}
