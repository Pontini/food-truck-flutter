
import '../model/conversation.dart';
import '../repository/conversation_repository.dart';


class ObserveConversationsUseCase {
  final ConversationRepository repository;

  ObserveConversationsUseCase(
    this.repository,
  );

  Stream<List<Conversation>> call() {
    return repository
        .observeConversations();
  }
}
