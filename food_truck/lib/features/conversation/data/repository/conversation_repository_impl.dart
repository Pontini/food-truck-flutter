
import '../../domain/model/conversation.dart';

import '../../domain/repository/conversation_repository.dart';

import '../datasource/local/conversation_local_datasource.dart';
import '../datasource/remote/conversation_remote_datasource.dart';
import '../datasource/websocket/conversation_websocket_datasource.dart';

import '../mapper/conversation_mapper.dart';

class ConversationRepositoryImpl
    implements ConversationRepository {
  final ConversationRemoteDatasource
      remoteDatasource;

  final ConversationLocalDatasource
      localDatasource;

  final ConversationWebSocketDatasource
      websocketDatasource;

  ConversationRepositoryImpl({
    required this.remoteDatasource,
    required this.localDatasource,
    required this.websocketDatasource,
  });

  @override
  Stream<List<Conversation>>
      observeConversations() {
    return localDatasource
        .observeConversations()
        .map(
          (models) => models
              .map((e) => e.toEntity())
              .toList(),
        );
  }

  Future<void> syncConversations() async {
    final remoteConversations =
        await remoteDatasource
            .getConversations();

    final localModels =
        remoteConversations
            .map(
              (e) => e.toEntity(),
            )
            .toList();

    await localDatasource
        .saveConversations(localModels);
  }

  Future<void> connect() async {
    await websocketDatasource.connect();

    websocketDatasource
        .observeConversations()
        .listen(
      (conversationResponse) async {
        final localModel =
        conversationResponse.toEntity();

        await localDatasource
            .saveConversations(
          [localModel],
        );
      },
    );
  }
}
