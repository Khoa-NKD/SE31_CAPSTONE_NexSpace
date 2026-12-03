import 'package:flutter/material.dart';
import 'package:ui_kit/src/widgets/qr_matrix_encoder.dart';

class QrCodeView extends StatelessWidget {
  const QrCodeView({
    super.key,
    required this.data,
    this.size = 180,
    this.padding = 12,
  });

  final String data;
  final double size;
  final double padding;

  @override
  Widget build(BuildContext context) {
    QrMatrix? matrix;
    try {
      matrix = QrMatrix.encode(data);
    } catch (_) {
      matrix = null;
    }

    if (matrix == null) {
      return Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(data, textAlign: TextAlign.center),
      );
    }

    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black12),
      ),
      child: CustomPaint(
        painter: _QrCodePainter(matrix),
        size: Size.square(size - padding * 2),
      ),
    );
  }
}

class _QrCodePainter extends CustomPainter {
  const _QrCodePainter(this.matrix);

  final QrMatrix matrix;

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / matrix.size;
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    for (var y = 0; y < matrix.size; y++) {
      for (var x = 0; x < matrix.size; x++) {
        if (matrix.modules[y][x]) {
          canvas.drawRect(
            Rect.fromLTWH(x * cell, y * cell, cell + 0.3, cell + 0.3),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _QrCodePainter oldDelegate) =>
      oldDelegate.matrix.modules != matrix.modules;
}
