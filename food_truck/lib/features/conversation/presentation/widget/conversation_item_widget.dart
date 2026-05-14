import 'package:flutter/material.dart';

import '../../domain/model/conversation.dart';


class ConversationItemWidget
    extends StatelessWidget {
  final Conversation conversation;

  final VoidCallback onTap;

  const ConversationItemWidget({
    super.key,
    required this.conversation,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: const CircleAvatar(
        child: Icon(Icons.chat_bubble_outline),
      ),
      title: Text(conversation.title),
      subtitle: Text(
        conversation.lastMessage,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Text(
        '${conversation.updatedAt.hour}:${conversation.updatedAt.minute}',
      ),
    );
  }
}