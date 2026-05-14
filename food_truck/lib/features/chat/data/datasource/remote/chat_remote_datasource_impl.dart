
import 'package:dio/dio.dart';

import '../../dto/message_dto.dart';

import 'chat_remote_datasource.dart';

class ChatRemoteDatasourceImpl
    implements ChatRemoteDatasource {
  final Dio dio;

  ChatRemoteDatasourceImpl(this.dio);

  @override
  Future<List<MessageDto>> getMessages(
    String channelId,
  ) async {
    final response = await dio.get(
      '/channels/$channelId/messages',
    );

    return (response.data as List)
        .map(
          (e) => MessageDto.fromJson(e),
        )
        .toList();
  }
}
