
import '../../dto/conversation_dto.dart';

abstract class ConversationRemoteDatasource {
  Future<List<ConversationResponse>>
      getConversations();
}
