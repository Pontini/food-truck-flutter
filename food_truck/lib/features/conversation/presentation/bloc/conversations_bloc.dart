import 'package:flutter_bloc/flutter_bloc.dart';


import '../../domain/usecase/observe_conversations_usecase.dart';
import 'conversations_event.dart';
import 'conversations_state.dart';

class ConversationsBloc extends Bloc<
    ConversationsEvent,
    ConversationsState> {
  final ObserveConversationsUseCase
  observeConversationsUseCase;

  ConversationsBloc({
    required this.observeConversationsUseCase,
  }) : super(const ConversationsInitial()) {
    on<LoadConversationsRequested>(
      _onLoadConversations,
    );
  }

  Future<void> _onLoadConversations(
      LoadConversationsRequested event,
      Emitter<ConversationsState> emit,
      ) async {
    emit(const ConversationsLoading());

    await emit.forEach(
      observeConversationsUseCase(),
      onData: (conversations) {
        return ConversationsSuccess(
          conversations,
        );
      },
      onError: (_, __) {
        return const ConversationsError(
          'Error loading conversations',
        );
      },
    );
  }
}