
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecase/observe_conversations_usecase.dart';

import 'conversation_event.dart';
import 'conversation_state.dart';

class ConversationBloc extends Bloc<
    ConversationEvent,
    ConversationState> {
  final ObserveConversationsUseCase
      observeConversationsUseCase;

  ConversationBloc({
    required this.observeConversationsUseCase,
  }) : super(const ConversationInitial()) {
    on<LoadConversationsRequested>(
      _onLoadConversations,
    );
  }

  Future<void> _onLoadConversations(
    LoadConversationsRequested event,
    Emitter<ConversationState> emit,
  ) async {
    emit(const ConversationLoading());

    await emit.forEach(
      observeConversationsUseCase(),
      onData: (conversations) {
        return ConversationSuccess(
          conversations,
        );
      },
      onError: (_, __) {
        return const ConversationError(
          'Error loading conversations',
        );
      },
    );
  }
}
