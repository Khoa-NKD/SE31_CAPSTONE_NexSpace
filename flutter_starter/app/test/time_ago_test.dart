import 'package:app/src/utils/time_ago.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime.utc(2026, 12, 2, 12);

  for (final (elapsed, expected) in [
    (const Duration(seconds: 30), 'vừa xong'),
    (const Duration(minutes: 5), '5 phút trước'),
    (const Duration(hours: 3), '3 giờ trước'),
    (const Duration(days: 2), '2 ngày trước'),
  ]) {
    test('formats $elapsed as "$expected"', () {
      expect(timeAgo(now.subtract(elapsed), now: now), expected);
    });
  }

  test('shows the date when older than 30 days', () {
    final old = DateTime(2026, 1, 15, 12);

    expect(timeAgo(old, now: DateTime(2026, 12, 2)), '15/1/2026');
  });
}
