import 'package:dio/dio.dart';

import '../../dto/conversation_dto.dart';

import 'conversation_remote_datasource.dart';

class ConversationRemoteDatasourceImpl
    implements ConversationRemoteDatasource {

  final Dio dio;

  ConversationRemoteDatasourceImpl(
      this.dio,
      );

  @override
  Future<List<ConversationResponse>>
  getConversations() async {

    final response = await dio.get(
      '/users',
    );

    return (response.data as List)
        .map(
          (json) =>
          ConversationResponse.fromJson(json),
    )
        .toList();
  }
}