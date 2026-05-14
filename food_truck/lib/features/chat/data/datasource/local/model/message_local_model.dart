
class MessageLocalModel {
    final int? id;

    final String messageId;

    final String text;

    final String channelId;

    final DateTime createdAt;

    const MessageLocalModel(
    {
        this.id,
        required this.messageId,
        required this.text,
        required this.channelId,
        required this.createdAt,
    });

    Map<String, dynamic> toMap()
    {
        return {
            'id': id,
            'message_id': messageId,
            'text': text,
            'channel_id': channelId,
            'created_at':
            createdAt.millisecondsSinceEpoch,
        };
    }

    factory MessageLocalModel.fromMap(
    Map<String, dynamic> map,
    )
    {
        return MessageLocalModel(
            id: map['id'] as int?,
            messageId: map['message_id'] as String,
            text: map['text'] as String,
            channelId: map['channel_id'] as String,
            createdAt:
            DateTime. fromMillisecondsSinceEpoch (
                map['created_at'] as int,
        ),
        );
    }

    MessageLocalModel copyWith(
    {
        int? id,
        String? messageId,
        String? text,
        String? channelId,
        DateTime? createdAt,
    })
    {
        return MessageLocalModel(
            id: id ?? this.id,
        messageId: messageId ?? this.messageId,
        text: text ?? this.text,
        channelId: channelId ?? this.channelId,
        createdAt: createdAt ?? this.createdAt,
        );
    }

    @override
    String toString()
    {
        return '''
        MessageLocalModel(
            id: $id,
        messageId: $messageId,
        text: $text,
        channelId: $channelId,
        createdAt: $createdAt,
        )
        ''';
    }

    @override
    bool operator ==(Object other)
    {
        if (identical(this, other)) {
            return true;
        }

        return other is MessageLocalModel &&
                other.id == id &&
                other.messageId == messageId &&
                other.text == text &&
                other.channelId == channelId &&
                other.createdAt == createdAt;
    }

    @override
    int get hashCode
    {
        return Object.hash(
            id,
            messageId,
            text,
            channelId,
            createdAt,
        );
    }
}