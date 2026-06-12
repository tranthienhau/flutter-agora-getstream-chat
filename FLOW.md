# Screenshot capture flow

Real captures from the iOS Simulator via an integration-test driver (no mockups).

## Steps

1. Boot the simulator:
   ```bash
   xcrun simctl boot "iPhone 17 Pro"
   open -a Simulator
   ```
2. Scaffold the iOS platform folder (lib-only project) and get dependencies:
   ```bash
   flutter create . --platforms=ios --project-name flutter_agora_getstream_chat
   flutter pub get
   ```
3. Drive the screenshot test:
   ```bash
   flutter drive \
     --driver test_driver/integration_test.dart \
     --target integration_test/screenshot_test.dart \
     -d "iPhone 17 Pro"
   ```
4. Build the demo GIF from the PNGs:
   ```bash
   cd screenshots
   ffmpeg -y -framerate 1 -pattern_type glob -i '*.png' \
     -vf "scale=320:-1:flags=lanczos,split[s0][s1];[s0]palettegen[p];[s1][p]paletteuse" \
     -loop 0 demo.gif
   ```

PNGs + `demo.gif` are written to `screenshots/` and embedded in `README.md`.

## How it works

- `test_driver/integration_test.dart` - `integrationDriver(onScreenshot:)` writes each PNG to `screenshots/<name>.png`.
- `integration_test/screenshot_test.dart` - pumps the app router inside a `ProviderScope`, then drives the real navigation:
  1. `01-channels` - the channel list (direct, club, group, broadcast) seeded from `channelsProvider`.
  2. Taps the "Alice" row to push the chat screen -> `02-chat` with seeded messages and the voice/video call actions.
  3. `pageBack()` to the list, taps "Market Updates" to push the broadcast screen -> `03-broadcast`.
- Each shot calls `binding.convertFlutterSurfaceToImage()` once up front, then `binding.takeScreenshot('NN-name')` after `pumpAndSettle()`.
