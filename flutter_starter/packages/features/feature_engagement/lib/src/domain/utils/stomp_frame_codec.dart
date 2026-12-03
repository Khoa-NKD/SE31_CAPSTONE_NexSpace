class StompFrame {
  const StompFrame({
    required this.command,
    this.headers = const {},
    this.body = '',
  });

  final String command;
  final Map<String, String> headers;
  final String body;
}

abstract final class StompFrameCodec {
  static Uri buildWsChatUri(String apiBaseUrl) {
    final uri = Uri.parse(apiBaseUrl.trim());
    final wsScheme = uri.scheme == 'https' ? 'wss' : 'ws';
    final path = uri.path.endsWith('/')
        ? '${uri.path}ws-chat'
        : '${uri.path}/ws-chat';
    return uri.replace(
      scheme: wsScheme,
      path: path,
      query: null,
      fragment: null,
    );
  }

  static String encodeConnect(String? accessToken) {
    final buf = StringBuffer()
      ..writeln('CONNECT')
      ..writeln('accept-version:1.2,1.1')
      ..writeln('heart-beat:10000,10000');
    if (accessToken != null && accessToken.isNotEmpty) {
      buf.writeln('Authorization:Bearer $accessToken');
    }
    buf.writeln();
    buf.write('\x00');
    return buf.toString();
  }

  static String encodeSubscribe({
    required String id,
    required String destination,
  }) {
    final buf = StringBuffer()
      ..writeln('SUBSCRIBE')
      ..writeln('id:$id')
      ..writeln('destination:$destination')
      ..writeln('ack:auto')
      ..writeln()
      ..write('\x00');
    return buf.toString();
  }

  static String encodeUnsubscribe(String id) {
    final buf = StringBuffer()
      ..writeln('UNSUBSCRIBE')
      ..writeln('id:$id')
      ..writeln()
      ..write('\x00');
    return buf.toString();
  }

  static String encodeDisconnect() => 'DISCONNECT\n\n\x00';

  static List<StompFrame> parseBuffer(String rawBuffer) {
    final frames = <StompFrame>[];
    final segments = rawBuffer.split('\x00');
    for (var i = 0; i < segments.length - 1; i++) {
      final parsed = _parseSingle(segments[i]);
      if (parsed != null) {
        frames.add(parsed);
      }
    }
    return frames;
  }

  static String remainderAfterParse(String rawBuffer) {
    final lastNull = rawBuffer.lastIndexOf('\x00');
    if (lastNull < 0) return rawBuffer;
    return rawBuffer.substring(lastNull + 1);
  }

  static StompFrame? _parseSingle(String raw) {
    final trimmed = raw.replaceAll('\r\n', '\n').trimLeft();
    if (trimmed.isEmpty) return null;

    final separatorIndex = trimmed.indexOf('\n\n');
    final headerPart = separatorIndex >= 0
        ? trimmed.substring(0, separatorIndex)
        : trimmed;
    final body = separatorIndex >= 0
        ? trimmed.substring(separatorIndex + 2)
        : '';

    final lines = headerPart.split('\n');
    if (lines.isEmpty) return null;
    final command = lines.first.trim();
    if (command.isEmpty) return null;

    final headers = <String, String>{};
    for (var i = 1; i < lines.length; i++) {
      final colon = lines[i].indexOf(':');
      if (colon > 0) {
        final key = lines[i].substring(0, colon).trim();
        final value = lines[i].substring(colon + 1).trim();
        headers[key] = value;
      }
    }
    return StompFrame(command: command, headers: headers, body: body);
  }
}
