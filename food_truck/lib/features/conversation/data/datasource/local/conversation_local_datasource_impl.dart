
import 'dart:async';

import 'package:sqflite/sqflite.dart';

import '../../model/conversation_entity.dart';

import 'conversation_local_datasource.dart';

class ConversationLocalDatasourceImpl
    implements ConversationLocalDatasource {
  final Database database;

  final _controller = StreamController<
      List<ConversationEntity>>.broadcast();

  ConversationLocalDatasourceImpl(
    this.database,
  );

  @override
  Future<void> saveConversations(
    List<ConversationEntity>
        conversations,
  ) async {
    final batch = database.batch();

    for (final conversation
        in conversations) {
      batch.insert(
        'conversations',
        conversation.toMap(),
        conflictAlgorithm:
            ConflictAlgorithm.replace,
      );
    }

    await batch.commit();

    final result = await database.query(
      'conversations',
      orderBy: 'updated_at DESC',
    );

    final mapped = result
        .map(
      ConversationEntity.fromMap,
        )
        .toList();

    _controller.add(mapped);
  }

  @override
  Stream<List<ConversationEntity>>
      observeConversations() async* {
    final result = await database.query(
      'conversations',
      orderBy: 'updated_at DESC',
    );

    yield result
        .map(
      ConversationEntity.fromMap,
        )
        .toList();

    yield* _controller.stream;
  }
}
