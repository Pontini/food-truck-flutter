
import '../../model/conversation_entity.dart';

abstract class ConversationLocalDatasource {
  Future<void> saveConversations(
    List<ConversationEntity>
        conversations,
  );

  Stream<List<ConversationEntity>>
      observeConversations();
}
