
import '../../dto/conversation_dto.dart';

abstract class ConversationWebSocketDatasource {
  Future<void> connect();

  Stream<ConversationResponse>
      observeConversations();
}
