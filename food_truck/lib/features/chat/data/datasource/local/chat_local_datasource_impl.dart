
import 'dart:async';

import 'package:sqflite/sqflite.dart';


import 'chat_local_datasource.dart';
import 'model/message_local_model.dart';

class ChatLocalDatasourceImpl
    implements ChatLocalDatasource {
  final Database database;

  final _controller =
      StreamController<
          List<MessageLocalModel>>.broadcast();

  ChatLocalDatasourceImpl(this.database);

  @override
  Future<void> saveMessages(
    List<MessageLocalModel> messages,
  ) async {
    for (final message in messages) {
      await database.insert(
        'messages',
        message.toMap(),
      );
    }

    final result = await database.query(
      'messages',
    );

    final mapped = result
        .map(MessageLocalModel.fromMap)
        .toList();

    _controller.add(mapped);
  }

  @override
  Stream<List<MessageLocalModel>>
      observeMessages(
    String channelId,
  ) async* {
    final result = await database.query(
      'messages',
      where: 'channel_id = ?',
      whereArgs: [channelId],
    );

    yield result
        .map(MessageLocalModel.fromMap)
        .toList();

    yield* _controller.stream;
  }
}
