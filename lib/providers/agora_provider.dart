import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';
import 'config_provider.dart';

class AgoraController {
  final RtcEngine engine;
  AgoraController(this.engine);

  Future<void> init({required String appId}) async {
    await engine.initialize(RtcEngineContext(appId: appId));
  }

  Future<void> joinChannel({
    required String token,
    required String channelName,
    required bool video,
  }) async {
    await [Permission.microphone, Permission.camera].request();
    if (video) {
      await engine.enableVideo();
      await engine.startPreview();
    } else {
      await engine.enableAudio();
    }
    await engine.joinChannel(
      token: token,
      channelId: channelName,
      uid: 0,
      options: const ChannelMediaOptions(
        clientRoleType: ClientRoleType.clientRoleBroadcaster,
        channelProfile: ChannelProfileType.channelProfileCommunication,
      ),
    );
  }

  Future<void> leave() async {
    await engine.leaveChannel();
    await engine.stopPreview();
  }

  Future<void> dispose() async {
    await engine.release();
  }
}

final agoraControllerProvider = FutureProvider<AgoraController>((ref) async {
  final cfg = ref.watch(configProvider);
  final engine = createAgoraRtcEngine();
  final c = AgoraController(engine);
  await c.init(appId: cfg.agoraAppId);
  ref.onDispose(c.dispose);
  return c;
});
