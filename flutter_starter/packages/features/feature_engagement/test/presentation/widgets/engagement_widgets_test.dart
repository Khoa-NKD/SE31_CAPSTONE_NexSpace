import 'package:feature_engagement/src/domain/entities/notification.dart';
import 'package:feature_engagement/src/presentation/cubit/nexbot_state.dart';
import 'package:feature_engagement/src/presentation/widgets/nexbot_message_card.dart';
import 'package:feature_engagement/src/presentation/widgets/notification_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('NotificationTile renders title and triggers onTap', (
    tester,
  ) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: NotificationTile(
            item: const UserNotification(
              id: 1,
              type: NotificationType.payment,
              title: 'Thanh toán hoàn tất',
              content: 'Đơn #BK-10 đã xác nhận',
              read: false,
            ),
            onTap: () => tapped = true,
          ),
        ),
      ),
    );

    expect(find.text('Thanh toán hoàn tất'), findsOneWidget);
    await tester.tap(find.text('Thanh toán hoàn tất'));
    expect(tapped, true);
  });

  testWidgets('NexBotMessageCard renders suggestions and invokes callback', (
    tester,
  ) async {
    String? chosen;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: NexBotMessageCard(
            entry: const NexBotChatEntry(
              id: 'b1',
              isUser: false,
              content: 'Xin chào từ NexBot',
              suggestedQuestions: ['Đặt chỗ thế nào?'],
            ),
            onTapSuggestion: (q) => chosen = q,
          ),
        ),
      ),
    );

    expect(find.text('Xin chào từ NexBot'), findsOneWidget);
    await tester.tap(find.text('Đặt chỗ thế nào?'));
    expect(chosen, 'Đặt chỗ thế nào?');
  });
}
