import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:food_truck_flutter/features/conversation/domain/model/conversation.dart';
import 'package:food_truck_flutter/features/conversation/domain/usecase/observe_conversations_usecase.dart';
import 'package:food_truck_flutter/features/conversation/presentation/bloc/conversations_bloc.dart';
import 'package:food_truck_flutter/features/conversation/presentation/bloc/conversations_event.dart';
import 'package:food_truck_flutter/features/conversation/presentation/bloc/conversations_state.dart';

class MockObserveConversationsUseCase extends Mock
    implements ObserveConversationsUseCase {}

void main() {
  late MockObserveConversationsUseCase useCase;
  late List<Conversation> conversations;

  setUp(() {
    useCase = MockObserveConversationsUseCase();

    conversations = [
      Conversation(
        id: '1',
        title: 'Chat',
        lastMessage: 'Hello',
        updatedAt: DateTime.now(),
      )
    ];
  });

  blocTest<ConversationsBloc, ConversationsState>(
    'should emit loading and success when conversations load successfully',
    build: () {
      when(() => useCase())
          .thenAnswer((_) => Stream.value(conversations));

      return ConversationsBloc(
        observeConversationsUseCase: useCase,
      );
    },
    act: (bloc) => bloc.add(
      const LoadConversationsRequested(),
    ),
    expect: () => [
      const ConversationsLoading(),
      isA<ConversationsSuccess>(),
    ],
  );

  blocTest<ConversationsBloc, ConversationsState>(
    'should emit loading and error when stream throws error',
    build: () {
      when(() => useCase())
          .thenAnswer((_) => Stream.error(Exception()));

      return ConversationsBloc(
        observeConversationsUseCase: useCase,
      );
    },
    act: (bloc) => bloc.add(
      const LoadConversationsRequested(),
    ),
    expect: () => [
      const ConversationsLoading(),
      isA<ConversationsError>(),
    ],
  );
}
