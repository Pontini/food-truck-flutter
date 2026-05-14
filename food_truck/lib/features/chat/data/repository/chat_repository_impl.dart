
import '../../domain/entity/message.dart';
import '../../domain/repository/chat_repository.dart';

import '../datasource/local/chat_local_datasource.dart';
import '../datasource/remote/chat_remote_datasource.dart';
import '../datasource/websocket/chat_websocket_datasource.dart';
import '../mapper/message_mapper.dart';

class ChatRepositoryImpl
    implements ChatRepository {
  final ChatRemoteDatasource
      remoteDatasource;

  final ChatLocalDatasource
      localDatasource;

  final ChatWebSocketDatasource
      websocketDatasource;

  ChatRepositoryImpl({
    required this.remoteDatasource,
    required this.localDatasource,
    required this.websocketDatasource,
  });

  @override
  Future<void> connect() async {
    await websocketDatasource.connect();

    websocketDatasource
        .observeMessages()
        .listen(
      (messageDto) async {
        final localModel =
            messageDto.toLocalModel();

        await localDatasource.saveMessages(
          [localModel],
        );
      },
    );
  }

  @override
  Stream<List<Message>> observeMessages(
    String channelId,
  ) {
    return localDatasource
        .observeMessages(channelId)
        .map(
          (models) => models
              .map((e) => e.toEntity())
              .toList(),
        );
  }

  @override
  Future<void> sendMessage(
    String message,
  ) async {
    await websocketDatasource.sendMessage(
      message,
    );
  }

  @override
  Future<void> syncMessages(
    String channelId,
  ) async {
    final messages =
        await remoteDatasource
            .getMessages(channelId);

    final localModels = messages
        .map((e) => e.toLocalModel())
        .toList();

    await localDatasource.saveMessages(
      localModels,
    );
  }
}
