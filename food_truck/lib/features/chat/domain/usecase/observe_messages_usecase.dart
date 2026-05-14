
import '../entity/message.dart';
import '../repository/chat_repository.dart';

class ObserveMessagesUseCase {
  final ChatRepository repository;

  ObserveMessagesUseCase(this.repository);

  Stream<List<Message>> call(
    String channelId,
  ) {
    return repository.observeMessages(
      channelId,
    );
  }
}
