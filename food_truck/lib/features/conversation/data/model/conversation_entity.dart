
class ConversationEntity {
  final int? id;

  final String conversationId;

  final String title;

  final String lastMessage;

  final int updatedAt;

  const ConversationEntity({
    this.id,
    required this.conversationId,
    required this.title,
    required this.lastMessage,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'conversation_id': conversationId,
      'title': title,
      'last_message': lastMessage,
      'updated_at': updatedAt,
    };
  }

  factory ConversationEntity.fromMap(
    Map<String, dynamic> map,
  ) {
    return ConversationEntity(
      id: map['id'] as int?,
      conversationId:
          map['conversation_id'] as String,
      title: map['title'] as String,
      lastMessage:
          map['last_message'] as String,
      updatedAt:
          map['updated_at'] as int,
    );
  }
}
