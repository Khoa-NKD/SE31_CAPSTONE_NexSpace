import 'dart:math' as math;

import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:feature_workspaces/src/presentation/widgets/osm_workspace_preview_sheet.dart';
import 'package:flutter/material.dart';

class OsmWorkspaceMap extends StatefulWidget {
  const OsmWorkspaceMap({
    super.key,
    required this.workspaces,
    this.userLocation,
    this.selectedWorkspace,
    this.onSelectWorkspace,
  });

  final List<WorkspaceSummary> workspaces;
  final GeoPoint? userLocation;
  final WorkspaceSummary? selectedWorkspace;
  final ValueChanged<WorkspaceSummary?>? onSelectWorkspace;

  @override
  State<OsmWorkspaceMap> createState() => _OsmWorkspaceMapState();
}

class _OsmWorkspaceMapState extends State<OsmWorkspaceMap> {
  int _zoom = 13;

  GeoPoint get _center {
    if (widget.selectedWorkspace?.latitude != null &&
        widget.selectedWorkspace?.longitude != null) {
      return GeoPoint(
        lat: widget.selectedWorkspace!.latitude!,
        lng: widget.selectedWorkspace!.longitude!,
      );
    }
    if (widget.userLocation != null) return widget.userLocation!;
    for (final ws in widget.workspaces) {
      if (ws.latitude != null && ws.longitude != null) {
        return GeoPoint(lat: ws.latitude!, lng: ws.longitude!);
      }
    }
    return const GeoPoint(lat: 16.0544, lng: 108.2022);
  }

  @override
  Widget build(BuildContext context) {
    final withCoords = widget.workspaces
        .where((w) => w.latitude != null && w.longitude != null)
        .toList();

    return Stack(
      children: [
        LayoutBuilder(
          builder: (context, constraints) => _SlippyTileCanvas(
            center: _center,
            zoom: _zoom,
            width: constraints.maxWidth,
            height: constraints.maxHeight,
            workspaces: withCoords,
            selectedId: widget.selectedWorkspace?.id,
            userLocation: widget.userLocation,
            onSelect: widget.onSelectWorkspace,
          ),
        ),
        Positioned(
          top: 12,
          right: 12,
          child: Column(
            children: [
              FloatingActionButton.small(
                heroTag: 'osm_zoom_in',
                onPressed: _zoom < 17 ? () => setState(() => _zoom++) : null,
                child: const Icon(Icons.add),
              ),
              const SizedBox(height: 8),
              FloatingActionButton.small(
                heroTag: 'osm_zoom_out',
                onPressed: _zoom > 9 ? () => setState(() => _zoom--) : null,
                child: const Icon(Icons.remove),
              ),
            ],
          ),
        ),
        const Positioned(
          top: 12,
          left: 12,
          child: Card(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              child: Text('© OpenStreetMap'),
            ),
          ),
        ),
        if (widget.selectedWorkspace != null)
          Positioned(
            left: 12,
            right: 12,
            bottom: 12,
            child: OsmWorkspacePreviewSheet(
              workspace: widget.selectedWorkspace!,
              onClose: () => widget.onSelectWorkspace?.call(null),
            ),
          ),
      ],
    );
  }
}

class _SlippyTileCanvas extends StatelessWidget {
  const _SlippyTileCanvas({
    required this.center,
    required this.zoom,
    required this.width,
    required this.height,
    required this.workspaces,
    required this.selectedId,
    required this.userLocation,
    required this.onSelect,
  });

  static const double tileSize = 256.0;

  final GeoPoint center;
  final int zoom;
  final double width;
  final double height;
  final List<WorkspaceSummary> workspaces;
  final int? selectedId;
  final GeoPoint? userLocation;
  final ValueChanged<WorkspaceSummary?>? onSelect;

  double _lonToTileX(double lon) => (lon + 180.0) / 360.0 * math.pow(2.0, zoom);

  double _latToTileY(double lat) {
    final rad = lat * math.pi / 180.0;
    return (1.0 - math.log(math.tan(rad) + 1.0 / math.cos(rad)) / math.pi) /
        2.0 *
        math.pow(2.0, zoom);
  }

  Offset _pointOffset(GeoPoint pt, double cx, double cy) {
    final dx = (_lonToTileX(pt.lng) - cx) * tileSize + width / 2;
    final dy = (_latToTileY(pt.lat) - cy) * tileSize + height / 2;
    return Offset(dx, dy);
  }

  @override
  Widget build(BuildContext context) {
    final cx = _lonToTileX(center.lng);
    final cy = _latToTileY(center.lat);
    final maxTile = (1 << zoom) - 1;
    final centerTileX = cx.floor();
    final centerTileY = cy.floor();
    final halfX = (width / tileSize / 2).ceil() + 1;
    final halfY = (height / tileSize / 2).ceil() + 1;

    return InteractiveViewer(
      minScale: 0.7,
      maxScale: 2.5,
      child: SizedBox(
        width: width,
        height: height,
        child: Stack(
          children: [
            Container(
              color: Theme.of(context).colorScheme.surfaceContainerLowest,
            ),
            for (var tx = centerTileX - halfX; tx <= centerTileX + halfX; tx++)
              for (
                var ty = centerTileY - halfY;
                ty <= centerTileY + halfY;
                ty++
              )
                if (tx >= 0 && tx <= maxTile && ty >= 0 && ty <= maxTile)
                  Positioned(
                    left: (tx - cx) * tileSize + width / 2,
                    top: (ty - cy) * tileSize + height / 2,
                    width: tileSize,
                    height: tileSize,
                    child: Image.network(
                      'https://tile.openstreetmap.org/$zoom/$tx/$ty.png',
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Theme.of(context).colorScheme.outlineVariant
                                .withValues(alpha: 0.35),
                          ),
                        ),
                      ),
                    ),
                  ),
            if (userLocation != null)
              _buildPin(
                _pointOffset(userLocation!, cx, cy),
                const Icon(
                  Icons.my_location,
                  color: Colors.blueAccent,
                  size: 26,
                ),
              ),
            for (final ws in workspaces)
              _buildMarker(
                _pointOffset(
                  GeoPoint(lat: ws.latitude!, lng: ws.longitude!),
                  cx,
                  cy,
                ),
                ws,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPin(Offset pos, Widget child) {
    return Positioned(left: pos.dx - 13, top: pos.dy - 13, child: child);
  }

  Widget _buildMarker(Offset pos, WorkspaceSummary ws) {
    final isSelected = ws.id == selectedId;
    final price = ws.pricePerHour != null
        ? '${(ws.pricePerHour! / 1000).round()}k'
        : ws.name.substring(0, math.min(6, ws.name.length));
    return Positioned(
      left: pos.dx - 28,
      top: pos.dy - 18,
      child: GestureDetector(
        onTap: () => onSelect?.call(ws),
        child: Chip(
          visualDensity: VisualDensity.compact,
          backgroundColor: isSelected ? Colors.indigo : Colors.white,
          labelStyle: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
          label: Text(price),
        ),
      ),
    );
  }
}
