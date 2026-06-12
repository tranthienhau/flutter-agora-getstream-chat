# flutter-agora-getstream-chat

Flutter POC combining **GetStream Chat** (1:1 chat, club/group channels,
one-to-many broadcasting) with **Agora RTC** (1:1 voice & video, group voice
rooms). Companion stack to KMP / Go backend / Supabase / Firebase / Cloudinary
projects.

## Demo

Real captures from the running app on the iOS Simulator (not mockups). See
[FLOW.md](FLOW.md) for how they were generated.

| Channels | Chat | Broadcast |
| --- | --- | --- |
| ![Channels](screenshots/01-channels.png) | ![Chat](screenshots/02-chat.png) | ![Broadcast](screenshots/03-broadcast.png) |

![Demo](screenshots/demo.gif)

## Stack

- Flutter + Dart
- Riverpod (state)
- go_router (navigation)
- stream_chat_flutter (chat, channels, broadcast)
- agora_rtc_engine (RTC video/voice)
- permission_handler (camera/mic)

## Features

- Stream Chat connection w/ user JWT
- Direct + group channels
- "Club Chat" - threaded sub-channels under a club
- One-to-many broadcast channel (read-only for non-hosts)
- Agora 1:1 audio call (CallScreen)
- Agora video call w/ local + remote video tracks
- Group voice room (multi-host)

## Wire-up

Replace credentials in `lib/providers/config_provider.dart`:

- `streamApiKey` - GetStream public API key
- `streamUserToken` - JWT issued by your backend (Go service)
- `streamUserId` - chat user id
- `agoraAppId` - Agora project app id
- `agoraToken` - dynamic RTC token from Agora token server

## Run

```bash
flutter pub get
flutter run
```
