
class Conversation {
  final String id;

  final String title;

  final String lastMessage;

  final DateTime updatedAt;

  const Conversation({
    required this.id,
    required this.title,
    required this.lastMessage,
    required this.updatedAt,
  });
}
