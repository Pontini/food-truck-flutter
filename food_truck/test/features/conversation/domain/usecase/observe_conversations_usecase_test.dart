import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:food_truck_flutter/features/conversation/domain/model/conversation.dart';
import 'package:food_truck_flutter/features/conversation/domain/repository/conversation_repository.dart';
import 'package:food_truck_flutter/features/conversation/domain/usecase/observe_conversations_usecase.dart';

class MockConversationRepository extends Mock implements ConversationRepository {}

void main() {
  late ObserveConversationsUseCase useCase;
  late MockConversationRepository repository;

  setUp(() {
    repository = MockConversationRepository();
    useCase = ObserveConversationsUseCase(repository);
  });

  test('should return stream from repository', () async {
    when(() => repository.observeConversations())
        .thenAnswer(
          (_) => Stream.value([
            Conversation(
              id: '1',
              title: 'Chat',
              lastMessage: 'Hello',
              updatedAt: DateTime.now(),
            )
          ]),
        );

    final result = await useCase().first;

    expect(result.length, 1);
    expect(result.first.id, '1');

    verify(() => repository.observeConversations()).called(1);
  });
}
