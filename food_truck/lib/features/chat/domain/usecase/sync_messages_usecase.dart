
import '../repository/chat_repository.dart';

class SyncMessagesUseCase {
  final ChatRepository repository;

  SyncMessagesUseCase(this.repository);

  Future<void> call(
    String channelId,
  ) {
    return repository.syncMessages(
      channelId,
    );
  }
}
