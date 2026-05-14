
import '../repository/chat_repository.dart';

class SendMessageUseCase {
  final ChatRepository repository;

  SendMessageUseCase(this.repository);

  Future<void> call(String message) {
    return repository.sendMessage(
      message,
    );
  }
}
