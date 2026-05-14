
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecase/connect_chat_usecase.dart';
import '../../domain/usecase/observe_messages_usecase.dart';
import '../../domain/usecase/send_message_usecase.dart';
import '../../domain/usecase/sync_messages_usecase.dart';

import 'chat_event.dart';
import 'chat_state.dart';

class ChatBloc
    extends Bloc<ChatEvent, ChatState> {
  final ObserveMessagesUseCase
      observeMessagesUseCase;

  final ConnectChatUseCase
      connectChatUseCase;

  final SyncMessagesUseCase
      syncMessagesUseCase;

  final SendMessageUseCase
      sendMessageUseCase;

  StreamSubscription? _subscription;

  ChatBloc({
    required this.observeMessagesUseCase,
    required this.connectChatUseCase,
    required this.syncMessagesUseCase,
    required this.sendMessageUseCase,
  }) : super(const ChatInitial()) {
    on<ConnectRequested>(_onConnect);

    on<MessagesUpdated>(
      _onMessagesUpdated,
    );

    on<SendMessageRequested>(
      _onSendMessage,
    );
  }

  Future<void> _onConnect(
    ConnectRequested event,
    Emitter<ChatState> emit,
  ) async {
    emit(const ChatLoading());

    await connectChatUseCase();

    await syncMessagesUseCase(
      event.channelId,
    );

    _subscription?.cancel();

    _subscription =
        observeMessagesUseCase(
      event.channelId,
    ).listen(
      (messages) {
        add(
          MessagesUpdated(messages),
        );
      },
    );
  }

  Future<void> _onMessagesUpdated(
    MessagesUpdated event,
    Emitter<ChatState> emit,
  ) async {
    emit(
      ChatSuccess(event.messages),
    );
  }

  Future<void> _onSendMessage(
    SendMessageRequested event,
    Emitter<ChatState> emit,
  ) async {
    await sendMessageUseCase(
      event.message,
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();

    return super.close();
  }
}
