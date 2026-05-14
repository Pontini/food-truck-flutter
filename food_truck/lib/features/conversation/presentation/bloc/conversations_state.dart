
import '../../domain/model/conversation.dart';

sealed class ConversationsState {
  const ConversationsState();
}

class ConversationsInitial
    extends ConversationsState {
  const ConversationsInitial();
}

class ConversationsLoading
    extends ConversationsState {
  const ConversationsLoading();
}

class ConversationsSuccess
    extends ConversationsState {
  final List<Conversation> conversations;

  const ConversationsSuccess(
      this.conversations,
      );
}

class ConversationsError
    extends ConversationsState {
  final String message;

  const ConversationsError(this.message);
}