
import '../model/conversation.dart';

abstract class ConversationRepository {
  Stream<List<Conversation>>
      observeConversations();
}
