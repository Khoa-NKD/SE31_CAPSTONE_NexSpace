import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/domain/entities/floor_map.dart';
import 'package:feature_booking/src/presentation/widgets/digital_pass_card.dart';
import 'package:feature_booking/src/presentation/widgets/floor_plan_2d_canvas.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui_kit/ui_kit.dart';

void main() {
  testWidgets('FloorPlan2dCanvas triggers onTapResource when node tapped', (
    tester,
  ) async {
    FloorResourceNode? tapped;
    const node = FloorResourceNode(
      id: 42,
      code: 'D-42',
      name: 'Desk 42',
      category: SeatCategory.desk,
      posX: 100,
      posY: 100,
      width: 200,
      height: 150,
    );
    const floor = FloorPlanLayout(
      id: 1,
      name: 'Floor 1',
      width: 400,
      height: 300,
      resources: [node],
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 400,
            height: 300,
            child: FloorPlan2dCanvas(
              floor: floor,
              availabilityById: const {},
              onTapResource: (n) => tapped = n,
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.byType(FloorPlan2dCanvas));
    expect(tapped?.id, 42);
  });

  testWidgets('DigitalPassCard renders QR code and booking details', (
    tester,
  ) async {
    const booking = BookingRecord(
      id: 1,
      bookingCode: 'BK-261203-PASS',
      status: BookingStatus.confirmed,
      workspaceName: 'NexSpace Hải Châu',
      resourceName: 'Focus Desk 01',
      resourceCode: 'D-01',
      finalPrice: 90000,
      qrTokenHash: 'nexspace-qr-token-001',
    );

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(child: DigitalPassCard(booking: booking)),
        ),
      ),
    );

    expect(find.byType(QrCodeView), findsOneWidget);
    expect(find.text('BK-261203-PASS'), findsOneWidget);
    expect(find.text('THẺ CHECK-IN ĐIỆN TỬ'), findsOneWidget);
  });
}
