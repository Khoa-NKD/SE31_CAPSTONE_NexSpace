import 'package:feature_booking/src/domain/entities/floor_map.dart';
import 'package:feature_booking/src/domain/utils/resource_status_helper.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const baseNode = FloorResourceNode(
    id: 10,
    code: 'D-10',
    name: 'Focus Desk 10',
    category: SeatCategory.desk,
  );

  test('resolveEffectiveStatus allows seat held by current user', () {
    const myHold = ResourceAvailability(
      resourceId: 10,
      code: 'D-10',
      name: 'Focus Desk 10',
      category: SeatCategory.desk,
      state: AvailabilityStatus.holding,
      isOccupiedByMe: true,
    );
    final res = resolveEffectiveStatus(baseNode, myHold);
    expect(res.available, isTrue);
    expect(res.heldByMe, isTrue);
    expect(res.status, AvailabilityStatus.holding);
  });

  test('resolveEffectiveStatus blocks seat held by another customer', () {
    const otherHold = ResourceAvailability(
      resourceId: 10,
      code: 'D-10',
      name: 'Focus Desk 10',
      category: SeatCategory.desk,
      state: AvailabilityStatus.holding,
      isOccupiedByMe: false,
    );
    final res = resolveEffectiveStatus(baseNode, otherHold);
    expect(res.available, isFalse);
    expect(res.status, AvailabilityStatus.locked);
  });

  test('computeServerAnchoredExpiry anchors expiry relative to serverTime', () {
    final before = DateTime.now();
    final target = computeServerAnchoredExpiry(
      serverTime: '2026-12-03T10:00:00',
      holdExpiresAt: '2026-12-03T10:10:00',
    );
    final diffSeconds = target.difference(before).inSeconds;
    expect(diffSeconds, inInclusiveRange(595, 605));
    expect(formatCountdownMmSs(125), '02:05');
  });
}
