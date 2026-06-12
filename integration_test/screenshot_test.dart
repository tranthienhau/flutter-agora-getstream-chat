import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:flutter_agora_getstream_chat/router.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  Future<void> shoot(WidgetTester tester, String name) async {
    await tester.pumpAndSettle();
    await binding.takeScreenshot(name);
  }

  testWidgets('capture chat + voice/video flow', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5B5BD6)),
            useMaterial3: true,
          ),
          routerConfig: appRouter,
        ),
      ),
    );
    await tester.pumpAndSettle();
    await binding.convertFlutterSurfaceToImage();
    await shoot(tester, '01-channels');

    // Open a direct-message channel -> chat screen with mock messages.
    await tester.tap(find.text('Alice'));
    await tester.pumpAndSettle();
    await shoot(tester, '02-chat');

    // Back to channels.
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Open the broadcast channel.
    await tester.tap(find.text('Market Updates'));
    await tester.pumpAndSettle();
    await shoot(tester, '03-broadcast');
  });
}
