import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:food_truck_flutter/features/conversation/data/datasource/remote/conversation_remote_datasource_impl.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late Dio dio;
  late ConversationRemoteDatasourceImpl datasource;

  setUp(() {
    dio = MockDio();
    datasource = ConversationRemoteDatasourceImpl(dio);
  });

  test('should return mapped conversations', () async {
    when(() => dio.get(any()))
        .thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: '/users'),
            data: [
              {
                'id': '1',
                'title': 'Chat',
                'last_message': 'Hello',
                'updated_at': 100,
              }
            ],
          ),
        );

    final result = await datasource.getConversations();

    expect(result.length, 1);
    expect(result.first.id, '1');
    expect(result.first.title, 'Chat');

    verify(() => dio.get('/users')).called(1);
  });
}
