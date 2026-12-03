import 'dart:async';

import 'package:feature_booking/src/domain/utils/resource_status_helper.dart';

class BookingHoldTimer {
  Timer? _timer;
  DateTime? _targetExpiry;

  void start({
    String? holdExpiresAt,
    String? serverTime,
    int? fallbackSeconds,
    required void Function(int remainingSeconds, bool expired) onTick,
  }) {
    _timer?.cancel();
    _targetExpiry = computeServerAnchoredExpiry(
      holdExpiresAt: holdExpiresAt,
      serverTime: serverTime,
      fallbackSeconds: fallbackSeconds,
    );
    void tick() {
      final target = _targetExpiry;
      if (target == null) return;
      final secs = target.difference(DateTime.now()).inSeconds;
      if (secs <= 0) {
        _timer?.cancel();
        onTick(0, true);
      } else {
        onTick(secs, false);
      }
    }

    tick();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => tick());
  }

  void cancel() => _timer?.cancel();
}
