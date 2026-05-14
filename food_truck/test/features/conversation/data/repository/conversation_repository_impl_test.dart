import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:food_truck_flutter/features/conversation/data/datasource/local/conversation_local_datasource.dart';
import 'package:food_truck_flutter/features/conversation/data/datasource/remote/conversation_remote_datasource.dart';
import 'package:food_truck_flutter/features/conversation/data/datasource/websocket/conversation_websocket_datasource.dart';
import 'package:food_truck_flutter/features/conversation/data/dto/conversation_dto.dart';
import 'package:food_truck_flutter/features/conversation/data/model/conversation_entity.dart';
import 'package:food_truck_flutter/features/conversation/data/repository/conversation_repository_impl.dart';

class MockRemoteDatasource extends Mock implements ConversationRemoteDatasource {}
class MockLocalDatasource extends Mock implements ConversationLocalDatasource {}
class MockWebsocketDatasource extends Mock implements ConversationWebSocketDatasource {}

void main() {
  late ConversationRepositoryImpl repository;
  late MockRemoteDatasource remoteDatasource;
  late MockLocalDatasource localDatasource;
  late MockWebsocketDatasource websocketDatasource;

  setUp(() {
    remoteDatasource = MockRemoteDatasource();
    localDatasource = MockLocalDatasource();
    websocketDatasource = MockWebsocketDatasource();

    repository = ConversationRepositoryImpl(
      remoteDatasource: remoteDatasource,
      localDatasource: localDatasource,
      websocketDatasource: websocketDatasource,
    );
  });

  test('should observe mapped conversations', () async {
    when(() => localDatasource.observeConversations())
        .thenAnswer(
          (_) => Stream.value([
            const ConversationEntity(
              conversationId: '1',
              title: 'Chat',
              lastMessage: 'Hello',
              updatedAt: 100,
            )
          ]),
        );

    final result = await repository.observeConversations().first;

    expect(result.first.id, '1');
    expect(result.first.title, 'Chat');
  });

  test('should sync remote conversations into local datasource', () async {
    when(() => remoteDatasource.getConversations())
        .thenAnswer(
          (_) async => [
            const ConversationResponse(
              id: '1',
              title: 'Chat',
              lastMessage: 'Hello',
              updatedAt: 100,
            )
          ],
        );

    when(() => localDatasource.saveConversations(any()))
        .thenAnswer((_) async {});

    await repository.syncConversations();

    verify(() => remoteDatasource.getConversations()).called(1);
    verify(() => localDatasource.saveConversations(any())).called(1);
  });

  test('should connect websocket and save incoming conversations', () async {
    when(() => websocketDatasource.connect())
        .thenAnswer((_) async {});

    when(() => websocketDatasource.observeConversations())
        .thenAnswer(
          (_) => Stream.value(
            const ConversationResponse(
              id: '1',
              title: 'Realtime Chat',
              lastMessage: 'New Message',
              updatedAt: 100,
            ),
          ),
        );

    when(() => localDatasource.saveConversations(any()))
        .thenAnswer((_) async {});

    await repository.connect();

    await Future.delayed(const Duration(milliseconds: 10));
    verify(() => websocketDatasource.connect()).called(1);
    verify(() => localDatasource.saveConversations(any())).called(1);
  });
}
