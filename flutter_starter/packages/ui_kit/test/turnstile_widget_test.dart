import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui_kit/ui_kit.dart';

void main() {
  testWidgets('TurnstileWidget renders SizedBox.shrink when siteKey is empty', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TurnstileWidget(
            siteKey: '',
            baseUrl: 'https://se31capstonenexspace.vercel.app',
            action: TurnstileAction.login,
            onTokenChanged: (_) {},
          ),
        ),
      ),
    );

    expect(find.byType(TurnstileWidget), findsOneWidget);
    expect(find.byType(SizedBox), findsOneWidget);
    expect(find.byType(Card), findsNothing);
  });

  testWidgets(
    'TurnstileWidget shows fallback message without WebViewPlatform',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TurnstileWidget(
              siteKey: 'test-turnstile-site-key',
              baseUrl: 'https://example.com',
              action: TurnstileAction.login,
              onTokenChanged: (_) {},
            ),
          ),
        ),
      );

      expect(find.textContaining('Turnstile'), findsOneWidget);
    },
  );
}
