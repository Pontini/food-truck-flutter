
import '../entity/message.dart';

abstract class ChatRepository {
  Stream<List<Message>> observeMessages(
    String channelId,
  );

  Future<void> connect();

  Future<void> syncMessages(
    String channelId,
  );

  Future<void> sendMessage(
    String message,
  );
}
