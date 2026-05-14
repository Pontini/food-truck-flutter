import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injector.dart';
import '../../../../core/router/routes.dart';
import '../bloc/conversations_bloc.dart';
import '../bloc/conversations_event.dart';
import '../bloc/conversations_state.dart';
import '../widget/conversation_item_widget.dart';

class ConversationsPage extends StatelessWidget {
  const ConversationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ConversationsBloc>()
        ..add(
          const LoadConversationsRequested(),
        ),
      child: const ConversationsView(),
    );
  }
}

class ConversationsView extends StatelessWidget {
  const ConversationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Conversations'),
      ),
      body: BlocBuilder<
          ConversationsBloc,
          ConversationsState>(
        builder: (_, state) {
          switch (state) {
            case ConversationsLoading():
              return const Center(
                child:
                CircularProgressIndicator(),
              );

            case ConversationsSuccess():
              return ListView.separated(
                itemCount:
                state.conversations.length,
                separatorBuilder: (_, __) {
                  return const Divider(
                    height: 1,
                  );
                },
                itemBuilder: (_, index) {
                  final conversation =
                  state.conversations[index];

                  return ConversationItemWidget(
                    conversation: conversation,
                    onTap: () {
                      context.push(
                        Routes.chat,
                        extra: conversation.id,
                      );
                    },
                  );
                },
              );

            case ConversationsError():
              return Center(
                child: Text(state.message),
              );

            default:
              return const SizedBox();
          }
        },
      ),
    );
  }
}