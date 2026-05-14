
class Message {
  final String id;

  final String text;

  final String channelId;

  final DateTime createdAt;

  const Message({
    required this.id,
    required this.text,
    required this.channelId,
    required this.createdAt,
  });
}
