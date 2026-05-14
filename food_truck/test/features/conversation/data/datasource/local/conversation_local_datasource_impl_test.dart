import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sqflite/sqflite.dart';

import 'package:food_truck_flutter/features/conversation/data/datasource/local/conversation_local_datasource_impl.dart';
import 'package:food_truck_flutter/features/conversation/data/model/conversation_entity.dart';

class MockDatabase extends Mock implements Database {}
class MockBatch extends Mock implements Batch {}

void main() {
  late Database database;
  late Batch batch;
  late ConversationLocalDatasourceImpl datasource;

  const entity = ConversationEntity(
    id: 1,
    conversationId: '1',
    title: 'Chat',
    lastMessage: 'Hello',
    updatedAt: 100,
  );

  setUp(() {
    database = MockDatabase();
    batch = MockBatch();
    datasource = ConversationLocalDatasourceImpl(database);

    when(() => database.batch()).thenReturn(batch);
    when(() => batch.insert(any(), any(), conflictAlgorithm: any(named: 'conflictAlgorithm')))
        .thenReturn(null);
    when(() => batch.commit()).thenAnswer((_) async => []);
  });

  test('should save conversations and emit updated list', () async {
    when(() => database.query(any(), orderBy: any(named: 'orderBy')))
        .thenAnswer((_) async => [entity.toMap()]);

    await datasource.saveConversations([entity]);

    verify(() => batch.insert(
      'conversations',
      entity.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    )).called(1);

    verify(() => batch.commit()).called(1);
  });

  test('should observe conversations from database', () async {
    when(() => database.query(any(), orderBy: any(named: 'orderBy')))
        .thenAnswer((_) async => [entity.toMap()]);

    final result = await datasource.observeConversations().first;

    expect(result.first.conversationId, '1');
    expect(result.first.title, 'Chat');
  });
}
