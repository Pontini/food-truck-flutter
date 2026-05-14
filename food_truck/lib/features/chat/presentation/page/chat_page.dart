
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injector.dart';

import '../bloc/chat_bloc.dart';
import '../bloc/chat_event.dart';
import '../bloc/chat_state.dart';

class ChatPage extends StatefulWidget {
  final String channelId;

  const ChatPage({
    super.key,
    required this.channelId,
  });

  @override
  State<ChatPage> createState() =>
      _ChatPageState();
}

class _ChatPageState
    extends State<ChatPage> {
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ChatBloc>()
        ..add(
          ConnectRequested(
            widget.channelId,
          ),
        ),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Realtime Chat'),
        ),
        body: Column(
          children: [
            Expanded(
              child: BlocBuilder<
                  ChatBloc,
                  ChatState>(
                builder: (_, state) {
                  switch (state) {
                    case ChatLoading():
                      return const Center(
                        child:
                            CircularProgressIndicator(),
                      );

                    case ChatSuccess():
                      return ListView.builder(
                        itemCount:
                            state.messages.length,
                        itemBuilder:
                            (_, index) {
                          final message =
                              state.messages[
                                  index];

                          return ListTile(
                            title: Text(
                              message.text,
                            ),
                          );
                        },
                      );

                    default:
                      return const SizedBox();
                  }
                },
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      context
                          .read<ChatBloc>()
                          .add(
                            SendMessageRequested(
                              controller.text,
                            ),
                          );

                      controller.clear();
                    },
                    icon: const Icon(
                      Icons.send,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
