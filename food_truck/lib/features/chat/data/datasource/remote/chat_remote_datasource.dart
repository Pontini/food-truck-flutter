
import '../../dto/message_dto.dart';

abstract class ChatRemoteDatasource {
  Future<List<MessageDto>> getMessages(
    String channelId,
  );
}
