
import '../../domain/model/conversation.dart';

sealed class ConversationState {
  const ConversationState();
}

class ConversationInitial
    extends ConversationState {
  const ConversationInitial();
}

class ConversationLoading
    extends ConversationState {
  const ConversationLoading();
}

class ConversationSuccess
    extends ConversationState {
  final List<Conversation> conversations;

  const ConversationSuccess(
    this.conversations,
  );
}

class ConversationError
    extends ConversationState {
  final String message;

  const ConversationError(this.message);
}
