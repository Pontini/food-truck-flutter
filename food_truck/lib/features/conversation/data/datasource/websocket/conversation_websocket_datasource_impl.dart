
import 'dart:convert';

import 'package:web_socket_channel/web_socket_channel.dart';

import '../../dto/conversation_dto.dart';

import 'conversation_websocket_datasource.dart';

class ConversationWebSocketDatasourceImpl
    implements ConversationWebSocketDatasource {
  late final WebSocketChannel channel;

  @override
  Future<void> connect() async {
    channel = WebSocketChannel.connect(
      Uri.parse(
        'wss://echo.websocket.events',
      ),
    );
  }

  @override
  Stream<ConversationResponse>
      observeConversations() {
    return channel.stream.map(
      (event) {
        final json = jsonDecode(event);

        return ConversationResponse.fromJson(
          json,
        );
      },
    );
  }
}
