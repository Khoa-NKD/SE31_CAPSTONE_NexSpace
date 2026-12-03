import 'package:feature_engagement/src/domain/utils/stomp_frame_codec.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('buildWsChatUri maps http/https baseUrl to ws/wss /ws-chat', () {
    expect(
      StompFrameCodec.buildWsChatUri('http://10.0.2.2:8080').toString(),
      'ws://10.0.2.2:8080/ws-chat',
    );
    expect(
      StompFrameCodec.buildWsChatUri('https://api.nexspace.vn/').toString(),
      'wss://api.nexspace.vn/ws-chat',
    );
  });

  test(
    'encodeConnect and encodeSubscribe emit null-terminated STOMP frames',
    () {
      final connectFrame = StompFrameCodec.encodeConnect('jwt-123');
      expect(connectFrame, startsWith('CONNECT\n'));
      expect(connectFrame, contains('Authorization:Bearer jwt-123'));
      expect(connectFrame.endsWith('\x00'), true);

      final subFrame = StompFrameCodec.encodeSubscribe(
        id: 'sub-1',
        destination: '/topic/conversations/9',
      );
      expect(subFrame, contains('destination:/topic/conversations/9'));
      expect(subFrame.endsWith('\x00'), true);
    },
  );

  test('parseBuffer handles complete and partial STOMP frames safely', () {
    const chunk =
        'CONNECTED\nversion:1.2\n\n\x00'
        'MESSAGE\ndestination:/topic/conversations/9\n\n{"id":1}\x00'
        'MESSAGE\ndestination:/topic/partial';
    final frames = StompFrameCodec.parseBuffer(chunk);
    expect(frames.length, 2);
    expect(frames[0].command, 'CONNECTED');
    expect(frames[0].headers['version'], '1.2');
    expect(frames[1].command, 'MESSAGE');
    expect(frames[1].body, '{"id":1}');
    expect(
      StompFrameCodec.remainderAfterParse(chunk),
      'MESSAGE\ndestination:/topic/partial',
    );
  });
}
