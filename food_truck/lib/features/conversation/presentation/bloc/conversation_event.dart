
sealed class ConversationEvent {
  const ConversationEvent();
}

class LoadConversationsRequested
    extends ConversationEvent {
  const LoadConversationsRequested();
}
