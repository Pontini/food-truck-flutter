import '../../domain/entity/message.dart';

import '../datasource/local/model/message_local_model.dart';
import '../dto/message_dto.dart';
import '../model/message_local_model.dart';

extension MessageDtoMapper on MessageDto {
  MessageLocalModel toLocalModel() {
    return MessageLocalModel(
      messageId: id,
      text: text,
      channelId: channelId,
      createdAt: createdAt,
    );
  }

  Message toEntity() {
    return Message(
      id: id,
      text: text,
      channelId: channelId,
      createdAt: createdAt,
    );
  }
}

extension MessageLocalModelMapper
on MessageLocalModel {
  Message toEntity() {
    return Message(
      id: messageId,
      text: text,
      channelId: channelId,
      createdAt: createdAt,
    );
  }
}