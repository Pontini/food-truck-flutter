
import 'dart:convert';

import 'package:web_socket_channel/web_socket_channel.dart';

import '../../dto/message_dto.dart';

import 'chat_websocket_datasource.dart';

class ChatWebSocketDatasourceImpl
    implements ChatWebSocketDatasource {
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
  Future<void> disconnect() async {
    await channel.sink.close();
  }

  @override
  Stream<MessageDto> observeMessages() {
    return channel.stream.map((event) {
      final json = jsonDecode(event);

      return MessageDto.fromJson(json);
    });
  }

  @override
  Future<void> sendMessage(
    String message,
  ) async {
    channel.sink.add(
      jsonEncode({
        'id': DateTime.now()
            .millisecondsSinceEpoch
            .toString(),
        'text': message,
        'channel_id': '1',
      }),
    );
  }
}
