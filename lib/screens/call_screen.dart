import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/agora_provider.dart';
import '../providers/config_provider.dart';

class CallScreen extends ConsumerStatefulWidget {
  final String channelName;
  final bool video;
  const CallScreen({super.key, required this.channelName, required this.video});

  @override
  ConsumerState<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends ConsumerState<CallScreen> {
  AgoraController? _ctrl;
  int? _remoteUid;
  bool _muted = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _start());
  }

  Future<void> _start() async {
    final cfg = ref.read(configProvider);
    final ctrl = await ref.read(agoraControllerProvider.future);
    _ctrl = ctrl;
    ctrl.engine.registerEventHandler(RtcEngineEventHandler(
      onUserJoined: (_, uid, __) => setState(() => _remoteUid = uid),
      onUserOffline: (_, uid, __) => setState(() => _remoteUid = null),
    ));
    await ctrl.joinChannel(
      token: cfg.agoraToken,
      channelName: widget.channelName,
      video: widget.video,
    );
  }

  @override
  void dispose() {
    _ctrl?.leave();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: widget.video
                    ? _remoteUid != null
                        ? AgoraVideoView(
                            controller: VideoViewController.remote(
                              rtcEngine: _ctrl!.engine,
                              canvas: VideoCanvas(uid: _remoteUid),
                              connection: RtcConnection(channelId: widget.channelName),
                            ),
                          )
                        : const Text('Waiting for peer...',
                            style: TextStyle(color: Colors.white))
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 56,
                            backgroundColor: Colors.white24,
                            child: const Icon(Icons.person, size: 56, color: Colors.white),
                          ),
                          const SizedBox(height: 16),
                          Text(widget.channelName,
                              style: const TextStyle(color: Colors.white, fontSize: 20)),
                          const SizedBox(height: 8),
                          Text(_remoteUid == null ? 'Calling...' : 'Connected',
                              style: const TextStyle(color: Colors.white70)),
                        ],
                      ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _CallButton(
                    icon: _muted ? Icons.mic_off : Icons.mic,
                    color: Colors.white24,
                    onTap: () {
                      setState(() => _muted = !_muted);
                      _ctrl?.engine.muteLocalAudioStream(_muted);
                    },
                  ),
                  _CallButton(
                    icon: Icons.call_end,
                    color: Colors.red,
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                  ),
                  _CallButton(
                    icon: Icons.cameraswitch,
                    color: Colors.white24,
                    onTap: () => _ctrl?.engine.switchCamera(),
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

class _CallButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _CallButton({required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: onTap,
      child: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: Icon(icon, color: Colors.white, size: 28),
      ),
    );
  }
}
