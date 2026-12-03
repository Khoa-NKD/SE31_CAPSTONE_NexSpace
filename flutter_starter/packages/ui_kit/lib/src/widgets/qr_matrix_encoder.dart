import 'dart:convert';

import 'package:ui_kit/src/widgets/qr_reed_solomon.dart';

class QrMatrix {
  const QrMatrix({required this.size, required this.modules});

  final int size;
  final List<List<bool>> modules;

  static QrMatrix encode(String data) {
    final bytes = utf8.encode(data);
    final spec = qrLevelLSpecs.firstWhere(
      (s) => bytes.length <= s.maxBytes,
      orElse: () => throw ArgumentError('QR payload exceeds 271 UTF-8 bytes'),
    );

    final codewords = buildQrDataCodewords(bytes, spec);
    final streamBits = interleaveAndEncodeQrEc(codewords, spec);
    final grid = _QrGrid(spec.size);
    grid.placeFunctions(spec);
    grid.placeDataBits(streamBits);

    var bestPenalty = 1 << 30;
    List<List<bool>>? bestModules;

    for (var mask = 0; mask < 8; mask++) {
      final candidate = grid.applyMaskAndFormat(mask);
      final penalty = evaluateQrPenalty(candidate);
      if (penalty < bestPenalty) {
        bestPenalty = penalty;
        bestModules = candidate;
      }
    }
    return QrMatrix(size: spec.size, modules: bestModules!);
  }
}

class _QrGrid {
  _QrGrid(this.size)
    : _modules = List.generate(size, (_) => List<bool>.filled(size, false)),
      _isFunc = List.generate(size, (_) => List<bool>.filled(size, false));

  final int size;
  final List<List<bool>> _modules;
  final List<List<bool>> _isFunc;

  void _setFunc(int x, int y, bool dark) {
    if (x < 0 || y < 0 || x >= size || y >= size) return;
    _modules[y][x] = dark;
    _isFunc[y][x] = true;
  }

  void placeFunctions(QrVersionSpec spec) {
    _drawFinder(0, 0);
    _drawFinder(size - 7, 0);
    _drawFinder(0, size - 7);

    for (var i = 0; i < size; i++) {
      _setFunc(i, 6, i.isEven);
      _setFunc(6, i, i.isEven);
    }

    final pos = spec.alignments;
    for (var i = 0; i < pos.length; i++) {
      for (var j = 0; j < pos.length; j++) {
        final isCorner =
            (i == 0 && j == 0) ||
            (i == 0 && j == pos.length - 1) ||
            (i == pos.length - 1 && j == 0);
        if (!isCorner) _drawAlignment(pos[i], pos[j]);
      }
    }
    _reserveFormatAreas(spec.version);
  }

  void _drawFinder(int ox, int oy) {
    for (var dy = -1; dy <= 7; dy++) {
      for (var dx = -1; dx <= 7; dx++) {
        final inBounds = dx >= 0 && dx <= 6 && dy >= 0 && dy <= 6;
        final ring = dx == 0 || dx == 6 || dy == 0 || dy == 6;
        final inner = dx >= 2 && dx <= 4 && dy >= 2 && dy <= 4;
        _setFunc(ox + dx, oy + dy, inBounds && (ring || inner));
      }
    }
  }

  void _drawAlignment(int cx, int cy) {
    for (var dy = -2; dy <= 2; dy++) {
      for (var dx = -2; dx <= 2; dx++) {
        final dist = dx.abs() > dy.abs() ? dx.abs() : dy.abs();
        _setFunc(cx + dx, cy + dy, dist != 1);
      }
    }
  }

  void _reserveFormatAreas(int version) {
    for (var i = 0; i <= 8; i++) {
      if (i != 6) {
        _setFunc(8, i, false);
        _setFunc(i, 8, false);
      }
    }
    for (var i = size - 8; i < size; i++) {
      _setFunc(8, i, false);
      _setFunc(i, 8, false);
    }
    _setFunc(8, size - 8, true);

    if (version >= 7) {
      var rem = version;
      for (var i = 0; i < 12; i++) {
        rem = (rem << 1) ^ ((rem >> 11) * 0x1F25);
      }
      final bits = (version << 12) | rem;
      for (var i = 0; i < 18; i++) {
        final dark = ((bits >> i) & 1) != 0;
        final a = size - 11 + i % 3;
        final b = i ~/ 3;
        _setFunc(b, a, dark);
        _setFunc(a, b, dark);
      }
    }
  }

  void placeDataBits(List<int> bits) {
    var i = 0;
    for (var right = size - 1; right >= 1; right -= 2) {
      if (right == 6) right = 5;
      for (var vert = 0; vert < size; vert++) {
        for (var j = 0; j < 2; j++) {
          final x = right - j;
          final upward = ((right + 1) & 2) == 0;
          final y = upward ? size - 1 - vert : vert;
          if (!_isFunc[y][x] && i < bits.length) {
            _modules[y][x] = bits[i] == 1;
            i++;
          }
        }
      }
    }
  }

  List<List<bool>> applyMaskAndFormat(int mask) {
    final res = List.generate(size, (y) => List<bool>.from(_modules[y]));
    for (var y = 0; y < size; y++) {
      for (var x = 0; x < size; x++) {
        if (_isFunc[y][x]) continue;
        final invert = switch (mask) {
          0 => (x + y).isEven,
          1 => y.isEven,
          2 => x % 3 == 0,
          3 => (x + y) % 3 == 0,
          4 => ((x ~/ 3) + (y ~/ 2)).isEven,
          5 => (x * y) % 2 + (x * y) % 3 == 0,
          6 => ((x * y) % 2 + (x * y) % 3).isEven,
          7 => ((x + y) % 2 + (x * y) % 3).isEven,
          _ => false,
        };
        if (invert) res[y][x] = !res[y][x];
      }
    }
    final data = (1 << 3) | mask;
    var rem = data;
    for (var i = 0; i < 10; i++) {
      rem = (rem << 1) ^ ((rem >> 9) * 0x537);
    }
    final bits = ((data << 10) | rem) ^ 0x5412;
    for (var i = 0; i <= 5; i++) {
      res[i][8] = ((bits >> i) & 1) != 0;
    }
    res[7][8] = ((bits >> 6) & 1) != 0;
    res[8][8] = ((bits >> 7) & 1) != 0;
    res[8][7] = ((bits >> 8) & 1) != 0;
    for (var i = 9; i < 15; i++) {
      res[8][14 - i] = ((bits >> i) & 1) != 0;
    }
    for (var i = 0; i < 8; i++) {
      res[8][size - 1 - i] = ((bits >> i) & 1) != 0;
    }
    for (var i = 8; i < 15; i++) {
      res[size - 15 + i][8] = ((bits >> i) & 1) != 0;
    }
    return res;
  }
}
