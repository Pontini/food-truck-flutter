sealed class ConversationsEvent {
  const ConversationsEvent();
}

class LoadConversationsRequested
    extends ConversationsEvent {
  const LoadConversationsRequested();
}

class RefreshConversationsRequested
    extends ConversationsEvent {
  const RefreshConversationsRequested();
}