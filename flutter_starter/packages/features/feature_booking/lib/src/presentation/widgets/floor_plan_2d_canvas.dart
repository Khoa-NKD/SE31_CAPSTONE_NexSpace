import 'dart:math' as math;

import 'package:feature_booking/src/domain/entities/floor_map.dart';
import 'package:feature_booking/src/domain/utils/resource_status_helper.dart';
import 'package:flutter/material.dart';

class FloorPlan2dCanvas extends StatelessWidget {
  const FloorPlan2dCanvas({
    super.key,
    required this.floor,
    required this.availabilityById,
    this.selectedResourceId,
    this.categoryFilter,
    required this.onTapResource,
  });

  final FloorPlanLayout floor;
  final Map<int, ResourceAvailability> availabilityById;
  final int? selectedResourceId;
  final SeatCategory? categoryFilter;
  final ValueChanged<FloorResourceNode> onTapResource;

  @override
  Widget build(BuildContext context) {
    final canvasWidth = floor.width > 0 ? floor.width : 800.0;
    final canvasHeight = floor.height > 0 ? floor.height : 600.0;
    final visibleResources = categoryFilter == null
        ? floor.resources
        : floor.resources.where((r) => r.category == categoryFilter).toList();

    return InteractiveViewer(
      minScale: 0.4,
      maxScale: 3.0,
      boundaryMargin: const EdgeInsets.all(80),
      child: Center(
        child: AspectRatio(
          aspectRatio: canvasWidth / canvasHeight,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final scaleX = constraints.maxWidth / canvasWidth;
              final scaleY = constraints.maxHeight / canvasHeight;
              return GestureDetector(
                onTapUp: (details) {
                  final floorX = details.localPosition.dx / scaleX;
                  final floorY = details.localPosition.dy / scaleY;
                  for (final node in visibleResources.reversed) {
                    if (_hitTest(node, floorX, floorY)) {
                      onTapResource(node);
                      return;
                    }
                  }
                },
                child: CustomPaint(
                  painter: _FloorPlanPainter(
                    floor: floor,
                    resources: visibleResources,
                    availabilityById: availabilityById,
                    selectedId: selectedResourceId,
                    scaleX: scaleX,
                    scaleY: scaleY,
                    outlineColor: Theme.of(context).colorScheme.outlineVariant,
                  ),
                  size: Size(constraints.maxWidth, constraints.maxHeight),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  bool _hitTest(FloorResourceNode node, double x, double y) {
    final w = node.width > 0 ? node.width : 48.0;
    final h = node.height > 0 ? node.height : 48.0;
    final cx = node.posX + w / 2;
    final cy = node.posY + h / 2;
    final dx = x - cx;
    final dy = y - cy;
    final rad = -node.rotation * math.pi / 180.0;
    final rx = dx * math.cos(rad) - dy * math.sin(rad);
    final ry = dx * math.sin(rad) + dy * math.cos(rad);
    return rx.abs() <= w / 2 && ry.abs() <= h / 2;
  }
}

class _FloorPlanPainter extends CustomPainter {
  const _FloorPlanPainter({
    required this.floor,
    required this.resources,
    required this.availabilityById,
    required this.selectedId,
    required this.scaleX,
    required this.scaleY,
    required this.outlineColor,
  });

  final FloorPlanLayout floor;
  final List<FloorResourceNode> resources;
  final Map<int, ResourceAvailability> availabilityById;
  final int? selectedId;
  final double scaleX;
  final double scaleY;
  final Color outlineColor;

  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()..color = const Color(0xFFF8FAFC);
    final borderPaint = Paint()
      ..color = outlineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawRect(Offset.zero & size, bgPaint);
    canvas.drawRect(Offset.zero & size, borderPaint);

    for (final dec in floor.decorations) {
      _drawDecoration(canvas, dec);
    }
    for (final node in resources) {
      _drawResource(canvas, node);
    }
  }

  void _drawDecoration(Canvas canvas, FloorDecorationItem dec) {
    final rect = Rect.fromLTWH(
      dec.posX * scaleX,
      dec.posY * scaleY,
      (dec.width > 0 ? dec.width : 40) * scaleX,
      (dec.height > 0 ? dec.height : 40) * scaleY,
    );
    canvas.save();
    canvas.translate(rect.center.dx, rect.center.dy);
    canvas.rotate(dec.rotation * math.pi / 180.0);
    final centered = Rect.fromCenter(
      center: Offset.zero,
      width: rect.width,
      height: rect.height,
    );
    final fill = Paint()..color = _parseHex(dec.color).withValues(alpha: 0.45);
    canvas.drawRRect(
      RRect.fromRectAndRadius(centered, const Radius.circular(4)),
      fill,
    );
    _paintLabel(canvas, dec.label, centered.width, const Color(0xFF475569));
    canvas.restore();
  }

  void _drawResource(Canvas canvas, FloorResourceNode node) {
    final w = (node.width > 0 ? node.width : 48) * scaleX;
    final h = (node.height > 0 ? node.height : 48) * scaleY;
    final cx = node.posX * scaleX + w / 2;
    final cy = node.posY * scaleY + h / 2;
    final status = resolveEffectiveStatus(node, availabilityById[node.id]);
    final isSelected = node.id == selectedId;
    final fillColor = _statusColor(status.status);

    canvas.save();
    canvas.translate(cx, cy);
    canvas.rotate(node.rotation * math.pi / 180.0);
    final rect = Rect.fromCenter(center: Offset.zero, width: w, height: h);
    final rrect = RRect.fromRectAndRadius(
      rect,
      Radius.circular(node.category == SeatCategory.room ? 8 : 6),
    );
    canvas.drawRRect(
      rrect,
      Paint()..color = fillColor.withValues(alpha: isSelected ? 0.95 : 0.78),
    );
    canvas.drawRRect(
      rrect,
      Paint()
        ..color = isSelected ? const Color(0xFF1E293B) : fillColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = isSelected ? 2.5 : 1.2,
    );
    _paintLabel(canvas, node.code, w, Colors.white);
    canvas.restore();
  }

  void _paintLabel(Canvas canvas, String text, double maxW, Color color) {
    if (text.isEmpty || maxW < 18) return;
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
      ),
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout(maxWidth: maxW);
    painter.paint(canvas, Offset(-painter.width / 2, -painter.height / 2));
  }

  Color _statusColor(AvailabilityStatus status) => switch (status) {
    AvailabilityStatus.available => const Color(0xFF10B981),
    AvailabilityStatus.holding => const Color(0xFF3B82F6),
    AvailabilityStatus.locked => const Color(0xFFF59E0B),
    AvailabilityStatus.booked => const Color(0xFFEF4444),
    AvailabilityStatus.maintenance ||
    AvailabilityStatus.disabled => const Color(0xFF94A3B8),
  };

  Color _parseHex(String hex) {
    final clean = hex.replaceFirst('#', '');
    final value = int.tryParse(clean, radix: 16);
    if (value == null) return const Color(0xFFCBD5E1);
    return Color(0xFF000000 | value);
  }

  @override
  bool shouldRepaint(covariant _FloorPlanPainter old) =>
      old.floor != floor ||
      old.selectedId != selectedId ||
      old.availabilityById != availabilityById ||
      old.resources != resources;
}
