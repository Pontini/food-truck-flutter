
import '../../domain/model/conversation.dart';

import '../dto/conversation_dto.dart';
import '../model/conversation_entity.dart';

extension ConversationDtoMapper
    on ConversationResponse {
  ConversationEntity toEntity() {
    return ConversationEntity(
      conversationId: id,
      title: title,
      lastMessage: lastMessage,
      updatedAt: updatedAt,
    );
  }

  Conversation toConversation() {
    return Conversation(
      id: id,
      title: title,
      lastMessage: lastMessage,
      updatedAt:
          DateTime.fromMillisecondsSinceEpoch(
        updatedAt,
      ),
    );
  }
}

extension ConversationLocalModelMapper
    on ConversationEntity {
  Conversation toEntity() {
    return Conversation(
      id: conversationId,
      title: title,
      lastMessage: lastMessage,
      updatedAt:
          DateTime.fromMillisecondsSinceEpoch(
        updatedAt,
      ),
    );
  }
}
