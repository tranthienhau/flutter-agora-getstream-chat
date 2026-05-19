import 'package:go_router/go_router.dart';
import 'screens/channels_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/call_screen.dart';
import 'screens/broadcast_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (_, __) => const ChannelsScreen()),
    GoRoute(
      path: '/chat/:channelId',
      builder: (_, state) => ChatScreen(channelId: state.pathParameters['channelId']!),
    ),
    GoRoute(
      path: '/call/:channelName',
      builder: (_, state) => CallScreen(
        channelName: state.pathParameters['channelName']!,
        video: state.uri.queryParameters['video'] == '1',
      ),
    ),
    GoRoute(
      path: '/broadcast/:channelId',
      builder: (_, state) => BroadcastScreen(channelId: state.pathParameters['channelId']!),
    ),
  ],
);
