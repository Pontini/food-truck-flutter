
import '../../dto/message_dto.dart';

abstract class ChatWebSocketDatasource {
  Future<void> connect();

  Future<void> disconnect();

  Future<void> sendMessage(
    String message,
  );

  Stream<MessageDto> observeMessages();
}
