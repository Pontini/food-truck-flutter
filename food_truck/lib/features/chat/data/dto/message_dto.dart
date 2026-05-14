
class MessageDto {
  final String id;

  final String text;

  final String channelId;

  final DateTime createdAt;

  const MessageDto({
    required this.id,
    required this.text,
    required this.channelId,
    required this.createdAt,
  });

  factory MessageDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return MessageDto(
      id: json['id'],
      text: json['text'],
      channelId: json['channel_id'],
      createdAt: DateTime.now(),
    );
  }
}
