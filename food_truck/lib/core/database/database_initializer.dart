import 'package:path/path.dart';

import 'package:sqflite/sqflite.dart';

class DatabaseInitializer {
  static Future<Database> setup() async {
    final path = join(
      await getDatabasesPath(),
      'food_truck.db',
    );

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE messages(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            message_id TEXT UNIQUE,
            text TEXT,
            channel_id TEXT,
            created_at INTEGER
          )
        ''');


        await db.execute('''
          CREATE TABLE conversations(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            conversation_id TEXT UNIQUE,
            title TEXT,
            last_message TEXT,
            updated_at INTEGER
          )
        ''');
      },
    );
  }
}