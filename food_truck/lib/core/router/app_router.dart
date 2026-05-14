
import 'package:go_router/go_router.dart';

import '../../features/chat/presentation/page/chat_page.dart';

import '../../features/conversation/presentation/page/conversations_page.dart';
import 'routes.dart';

final router = GoRouter(
  initialLocation: Routes.conversations,
  routes: [
    GoRoute(
      path: Routes.conversations,
      builder: (_, __) {
        return const ConversationsPage();
      },
    ),
    GoRoute(
      path: Routes.chat,
      builder: (_, state) {
        final channelId =
        state.extra as String;

        return ChatPage(
          channelId: channelId,
        );
      },
    ),
  ],
);