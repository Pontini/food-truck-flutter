
class ConversationResponse {
  final String id;

  final String title;

  final String lastMessage;

  final int updatedAt;

  const ConversationResponse({
    required this.id,
    required this.title,
    required this.lastMessage,
    required this.updatedAt,
  });

  factory ConversationResponse.fromJson(
    Map<String, dynamic> json,
  ) {
    return ConversationResponse(
      id: json['id'] as String,
      title: json['title'] as String,
      lastMessage:
          json['last_message'] as String,
      updatedAt:
          json['updated_at'] as int,
    );
  }
}
