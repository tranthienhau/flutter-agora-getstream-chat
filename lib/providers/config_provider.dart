import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppConfig {
  final String streamApiKey;
  final String streamUserId;
  final String streamUserToken;
  final String agoraAppId;
  final String agoraToken;
  const AppConfig({
    required this.streamApiKey,
    required this.streamUserId,
    required this.streamUserToken,
    required this.agoraAppId,
    required this.agoraToken,
  });
}

final configProvider = Provider<AppConfig>((ref) {
  return const AppConfig(
    streamApiKey: 'YOUR_STREAM_API_KEY',
    streamUserId: 'demo_user',
    streamUserToken: 'YOUR_STREAM_USER_JWT',
    agoraAppId: 'YOUR_AGORA_APP_ID',
    agoraToken: 'YOUR_AGORA_TOKEN',
  );
});
