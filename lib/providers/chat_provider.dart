import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'config_provider.dart';

final streamClientProvider = Provider<StreamChatClient>((ref) {
  final cfg = ref.watch(configProvider);
  final client = StreamChatClient(cfg.streamApiKey);
  return client;
});

final connectUserProvider = FutureProvider<OwnUser?>((ref) async {
  final client = ref.watch(streamClientProvider);
  final cfg = ref.watch(configProvider);
  return client.connectUser(
    User(id: cfg.streamUserId, name: 'Demo User'),
    cfg.streamUserToken,
  );
});
