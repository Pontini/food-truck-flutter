
import '../repository/chat_repository.dart';

class ConnectChatUseCase {
  final ChatRepository repository;

  ConnectChatUseCase(this.repository);

  Future<void> call() {
    return repository.connect();
  }
}
