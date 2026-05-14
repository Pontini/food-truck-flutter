import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:sqflite/sqflite.dart';

import '../../features/conversation/data/datasource/local/conversation_local_datasource.dart';
import '../../features/conversation/data/datasource/local/conversation_local_datasource_impl.dart';
import '../../features/conversation/data/datasource/remote/conversation_remote_datasource.dart';
import '../../features/conversation/data/datasource/remote/conversation_remote_datasource_impl.dart';
import '../../features/conversation/data/datasource/websocket/conversation_websocket_datasource.dart';
import '../../features/conversation/data/datasource/websocket/conversation_websocket_datasource_impl.dart';
import '../../features/conversation/data/repository/conversation_repository_impl.dart';
import '../../features/conversation/domain/repository/conversation_repository.dart';
import '../../features/conversation/domain/usecase/observe_conversations_usecase.dart';
import '../../features/conversation/presentation/bloc/conversations_bloc.dart';
import '../database/database_initializer.dart';
import '../network/dio_factory.dart';
import '../../features/chat/data/datasource/local/chat_local_datasource.dart';
import '../../features/chat/data/datasource/local/chat_local_datasource_impl.dart';
import '../../features/chat/data/datasource/remote/chat_remote_datasource.dart';
import '../../features/chat/data/datasource/remote/chat_remote_datasource_impl.dart';
import '../../features/chat/data/datasource/websocket/chat_websocket_datasource.dart';
import '../../features/chat/data/datasource/websocket/chat_websocket_datasource_impl.dart';
import '../../features/chat/data/repository/chat_repository_impl.dart';
import '../../features/chat/domain/repository/chat_repository.dart';
import '../../features/chat/domain/usecase/connect_chat_usecase.dart';
import '../../features/chat/domain/usecase/observe_messages_usecase.dart';
import '../../features/chat/domain/usecase/send_message_usecase.dart';
import '../../features/chat/domain/usecase/sync_messages_usecase.dart';

import '../../features/chat/presentation/bloc/chat_bloc.dart';



final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  await _setupCore();

  await _setupDatasource();

  await _setupRepository();

  await _setupUseCases();

  await _setupBloc();
}

Future<void> _setupCore() async {
  getIt.registerLazySingleton<Dio>(
    DioFactory.create,
  );

  final database =
  await DatabaseInitializer.setup();

  getIt.registerSingleton<Database>(
    database,
  );
}

Future<void> _setupDatasource() async {


  getIt.registerLazySingleton<
      ChatLocalDatasource>(
        () => ChatLocalDatasourceImpl(
      getIt(),
    ),
  );

  getIt.registerLazySingleton<
      ChatRemoteDatasource>(
        () => ChatRemoteDatasourceImpl(
      getIt(),
    ),
  );

  getIt.registerLazySingleton<
      ChatWebSocketDatasource>(
    ChatWebSocketDatasourceImpl.new,
  );


  getIt.registerLazySingleton<
      ConversationLocalDatasource>(
        () => ConversationLocalDatasourceImpl(
      getIt(),
    ),
  );

  getIt.registerLazySingleton<
      ConversationRemoteDatasource>(
        () => ConversationRemoteDatasourceImpl(
      getIt(),
    ),
  );

  getIt.registerLazySingleton<
      ConversationWebSocketDatasource>(
          () => ConversationWebSocketDatasourceImpl()
  );
}

Future<void> _setupRepository() async {
  getIt.registerLazySingleton<ChatRepository>(
        () => ChatRepositoryImpl(
      remoteDatasource: getIt(),
      localDatasource: getIt(),
      websocketDatasource: getIt(),
    ),
  );

  getIt.registerLazySingleton<
      ConversationRepository>(
        () => ConversationRepositoryImpl(
      remoteDatasource: getIt(),
      localDatasource: getIt(),
      websocketDatasource: getIt(),
    ),
  );
}

Future<void> _setupUseCases() async {
  getIt.registerFactory(
        () => ObserveMessagesUseCase(
      getIt(),
    ),
  );

  getIt.registerFactory(
        () => SendMessageUseCase(
      getIt(),
    ),
  );

  getIt.registerFactory(
        () => ConnectChatUseCase(
      getIt(),
    ),
  );

  getIt.registerFactory(
        () => SyncMessagesUseCase(
      getIt(),
    ),
  );

  /// CONVERSATIONS

  getIt.registerFactory(
        () => ObserveConversationsUseCase(
      getIt(),
    ),
  );
}

Future<void> _setupBloc() async {
  getIt.registerFactory(
        () => ChatBloc(
      observeMessagesUseCase: getIt(),
      connectChatUseCase: getIt(),
      syncMessagesUseCase: getIt(),
      sendMessageUseCase: getIt(),
    ),
  );

  getIt.registerFactory(
        () => ConversationsBloc(
      observeConversationsUseCase:
      getIt(),
    ),
  );
}