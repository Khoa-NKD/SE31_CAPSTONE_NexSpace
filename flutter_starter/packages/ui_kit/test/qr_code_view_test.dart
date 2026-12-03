import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui_kit/src/widgets/qr_matrix_encoder.dart';
import 'package:ui_kit/ui_kit.dart';

void main() {
  test('QrMatrix.encode builds valid finder patterns for booking token', () {
    final matrix = QrMatrix.encode('BK-261203-XYZ9|sha256hash');
    expect(matrix.size, greaterThanOrEqualTo(25));
    expect(matrix.modules.length, matrix.size);
    // Top-left 7x7 finder outer ring + 3x3 center
    expect(matrix.modules[0][0], isTrue);
    expect(matrix.modules[3][3], isTrue);
    expect(matrix.modules[1][1], isFalse);
  });

  testWidgets('QrCodeView renders CustomPaint for booking pass', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: QrCodeView(data: 'BK-261203-PASS')),
      ),
    );

    expect(find.byType(QrCodeView), findsOneWidget);
    expect(find.byType(CustomPaint), findsWidgets);
  });
}
