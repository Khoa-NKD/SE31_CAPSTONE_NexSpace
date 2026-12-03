import 'dart:typed_data';

class QrVersionSpec {
  const QrVersionSpec({
    required this.version,
    required this.totalDataCodewords,
    required this.ecPerBlock,
    required this.g1Blocks,
    required this.g1DataCw,
    this.g2Blocks = 0,
    this.g2DataCw = 0,
    required this.alignments,
  });

  final int version;
  final int totalDataCodewords;
  final int ecPerBlock;
  final int g1Blocks;
  final int g1DataCw;
  final int g2Blocks;
  final int g2DataCw;
  final List<int> alignments;

  int get size => 17 + version * 4;
  int get maxBytes =>
      version <= 9 ? totalDataCodewords - 2 : totalDataCodewords - 3;
}

const List<QrVersionSpec> qrLevelLSpecs = [
  QrVersionSpec(
    version: 1,
    totalDataCodewords: 19,
    ecPerBlock: 7,
    g1Blocks: 1,
    g1DataCw: 19,
    alignments: [],
  ),
  QrVersionSpec(
    version: 2,
    totalDataCodewords: 34,
    ecPerBlock: 10,
    g1Blocks: 1,
    g1DataCw: 34,
    alignments: [6, 18],
  ),
  QrVersionSpec(
    version: 3,
    totalDataCodewords: 55,
    ecPerBlock: 15,
    g1Blocks: 1,
    g1DataCw: 55,
    alignments: [6, 22],
  ),
  QrVersionSpec(
    version: 4,
    totalDataCodewords: 80,
    ecPerBlock: 20,
    g1Blocks: 1,
    g1DataCw: 80,
    alignments: [6, 26],
  ),
  QrVersionSpec(
    version: 5,
    totalDataCodewords: 108,
    ecPerBlock: 26,
    g1Blocks: 1,
    g1DataCw: 108,
    alignments: [6, 30],
  ),
  QrVersionSpec(
    version: 6,
    totalDataCodewords: 136,
    ecPerBlock: 18,
    g1Blocks: 2,
    g1DataCw: 68,
    alignments: [6, 34],
  ),
  QrVersionSpec(
    version: 7,
    totalDataCodewords: 156,
    ecPerBlock: 20,
    g1Blocks: 2,
    g1DataCw: 78,
    alignments: [6, 22, 38],
  ),
  QrVersionSpec(
    version: 8,
    totalDataCodewords: 194,
    ecPerBlock: 24,
    g1Blocks: 2,
    g1DataCw: 97,
    alignments: [6, 24, 42],
  ),
  QrVersionSpec(
    version: 9,
    totalDataCodewords: 232,
    ecPerBlock: 30,
    g1Blocks: 2,
    g1DataCw: 116,
    alignments: [6, 26, 46],
  ),
  QrVersionSpec(
    version: 10,
    totalDataCodewords: 274,
    ecPerBlock: 18,
    g1Blocks: 2,
    g1DataCw: 68,
    g2Blocks: 2,
    g2DataCw: 69,
    alignments: [6, 28, 50],
  ),
];

List<int> buildQrDataCodewords(List<int> bytes, QrVersionSpec spec) {
  final bits = <int>[];
  void pushBits(int val, int len) {
    for (var i = len - 1; i >= 0; i--) {
      bits.add((val >> i) & 1);
    }
  }

  pushBits(0x4, 4);
  pushBits(bytes.length, spec.version <= 9 ? 8 : 16);
  for (final b in bytes) {
    pushBits(b, 8);
  }
  final maxDataBits = spec.totalDataCodewords * 8;
  final termLen = (maxDataBits - bits.length).clamp(0, 4);
  pushBits(0, termLen);
  while (bits.length % 8 != 0) {
    bits.add(0);
  }
  final result = <int>[];
  for (var i = 0; i < bits.length; i += 8) {
    var byte = 0;
    for (var b = 0; b < 8; b++) {
      byte = (byte << 1) | bits[i + b];
    }
    result.add(byte);
  }
  var padIdx = 0;
  while (result.length < spec.totalDataCodewords) {
    result.add(padIdx.isEven ? 0xEC : 0x11);
    padIdx++;
  }
  return result;
}

List<int> interleaveAndEncodeQrEc(List<int> data, QrVersionSpec spec) {
  final blocks = <List<int>>[];
  final ecBlocks = <List<int>>[];
  var offset = 0;
  final gen = _rsGenerator(spec.ecPerBlock);

  for (var b = 0; b < spec.g1Blocks; b++) {
    final slice = data.sublist(offset, offset + spec.g1DataCw);
    offset += spec.g1DataCw;
    blocks.add(slice);
    ecBlocks.add(_rsRemainder(slice, gen));
  }
  for (var b = 0; b < spec.g2Blocks; b++) {
    final slice = data.sublist(offset, offset + spec.g2DataCw);
    offset += spec.g2DataCw;
    blocks.add(slice);
    ecBlocks.add(_rsRemainder(slice, gen));
  }

  final out = <int>[];
  final maxDataLen = spec.g2DataCw > 0 ? spec.g2DataCw : spec.g1DataCw;
  for (var i = 0; i < maxDataLen; i++) {
    for (final block in blocks) {
      if (i < block.length) out.add(block[i]);
    }
  }
  for (var i = 0; i < spec.ecPerBlock; i++) {
    for (final ec in ecBlocks) {
      out.add(ec[i]);
    }
  }

  final bits = <int>[];
  for (final byte in out) {
    for (var b = 7; b >= 0; b--) {
      bits.add((byte >> b) & 1);
    }
  }
  return bits;
}

int evaluateQrPenalty(List<List<bool>> grid) {
  final n = grid.length;
  var score = 0;
  for (var r = 0; r < n; r++) {
    var runColor = false;
    var runLen = 0;
    for (var c = 0; c < n; c++) {
      if (grid[r][c] == runColor) {
        runLen++;
      } else {
        if (runLen >= 5) score += 3 + (runLen - 5);
        runColor = grid[r][c];
        runLen = 1;
      }
    }
    if (runLen >= 5) score += 3 + (runLen - 5);
  }
  final colCounts = Int32List(n);
  for (var r = 0; r < n; r++) {
    for (var c = 0; c < n; c++) {
      if (r + 1 < n &&
          c + 1 < n &&
          grid[r][c] == grid[r][c + 1] &&
          grid[r][c] == grid[r + 1][c] &&
          grid[r][c] == grid[r + 1][c + 1]) {
        score += 3;
      }
      if (grid[r][c]) colCounts[c]++;
    }
  }
  return score;
}

int _gfMul(int x, int y) {
  var res = 0;
  var a = x;
  var b = y;
  while (b > 0) {
    if ((b & 1) != 0) res ^= a;
    a <<= 1;
    if ((a & 0x100) != 0) a ^= 0x11D;
    b >>= 1;
  }
  return res;
}

List<int> _rsGenerator(int degree) {
  final poly = List<int>.filled(degree, 0)..[degree - 1] = 1;
  var root = 1;
  for (var i = 0; i < degree; i++) {
    for (var j = 0; j < degree; j++) {
      poly[j] = _gfMul(poly[j], root);
      if (j + 1 < degree) poly[j] ^= poly[j + 1];
    }
    root = _gfMul(root, 0x02);
  }
  return poly;
}

List<int> _rsRemainder(List<int> data, List<int> gen) {
  final res = List<int>.filled(gen.length, 0);
  for (final b in data) {
    final factor = b ^ res[0];
    for (var i = 0; i < res.length - 1; i++) {
      res[i] = res[i + 1];
    }
    res[res.length - 1] = 0;
    for (var i = 0; i < res.length; i++) {
      res[i] ^= _gfMul(gen[i], factor);
    }
  }
  return res;
}
