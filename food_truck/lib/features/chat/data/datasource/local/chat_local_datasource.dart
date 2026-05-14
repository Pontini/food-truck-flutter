import 'model/message_local_model.dart';

abstract class ChatLocalDatasource {
  Future<void> saveMessages(
      List<MessageLocalModel> messages,
      );

  Stream<List<MessageLocalModel>>
  observeMessages(
      String channelId,
      );
}