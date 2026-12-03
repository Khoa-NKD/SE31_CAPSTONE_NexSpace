import 'dart:async';
import 'dart:convert';

import 'package:feature_engagement/src/data/models/chat_models.dart';
import 'package:feature_engagement/src/domain/entities/chat.dart';
import 'package:feature_engagement/src/domain/utils/stomp_frame_codec.dart';
import 'package:network/network.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

sealed class StompChatEvent {
  const StompChatEvent();
}

class StompMessageReceived extends StompChatEvent {
  const StompMessageReceived(this.message);
  final BookingChatMessage message;
}

class StompConversationUpdated extends StompChatEvent {
  const StompConversationUpdated(this.conversation);
  final BookingConversation conversation;
}

class StompReadReceiptReceived extends StompChatEvent {
  const StompReadReceiptReceived(this.conversationId);
  final int conversationId;
}

class StompConnectionChanged extends StompChatEvent {
  const StompConnectionChanged(this.isConnected);
  final bool isConnected;
}

class StompChatClient {
  StompChatClient({required this.baseUrl, required this.tokenStore});

  final String baseUrl;
  final TokenStore tokenStore;

  Stream<StompChatEvent> connect({int? conversationId, int? userId}) {
    final controller = StreamController<StompChatEvent>();
    WebSocketChannel? channel;
    StreamSubscription<dynamic>? sub;
    var buffer = '';
    var disposed = false;

    Future<void> start() async {
      final token = await tokenStore.read();
      if (disposed || token == null || token.isEmpty) return;

      final uri = StompFrameCodec.buildWsChatUri(baseUrl);
      channel = WebSocketChannel.connect(uri);
      await channel!.ready;
      if (disposed) {
        await channel!.sink.close();
        return;
      }

      channel!.sink.add(StompFrameCodec.encodeConnect(token));
      sub = channel!.stream.listen(
        (chunk) {
          if (disposed) return;
          buffer += chunk.toString();
          final frames = StompFrameCodec.parseBuffer(buffer);
          buffer = StompFrameCodec.remainderAfterParse(buffer);
          for (final frame in frames) {
            if (frame.command == 'CONNECTED') {
              controller.add(const StompConnectionChanged(true));
              if (conversationId != null) {
                channel?.sink.add(
                  StompFrameCodec.encodeSubscribe(
                    id: 'conv-$conversationId',
                    destination: '/topic/conversations/$conversationId',
                  ),
                );
                channel?.sink.add(
                  StompFrameCodec.encodeSubscribe(
                    id: 'conv-read-$conversationId',
                    destination: '/topic/conversations/$conversationId/read',
                  ),
                );
              }
              if (userId != null && userId > 0) {
                channel?.sink.add(
                  StompFrameCodec.encodeSubscribe(
                    id: 'user-conv-$userId',
                    destination: '/topic/users/$userId/conversations',
                  ),
                );
              }
            } else if (frame.command == 'MESSAGE') {
              _dispatchMessage(
                frame,
                controller,
                conversationId: conversationId,
              );
            }
          }
        },
        onError: (_) {
          if (!disposed) controller.add(const StompConnectionChanged(false));
        },
        onDone: () {
          if (!disposed) controller.add(const StompConnectionChanged(false));
        },
      );
    }

    unawaited(
      start().catchError((_) {
        if (!disposed) controller.add(const StompConnectionChanged(false));
      }),
    );

    controller.onCancel = () async {
      disposed = true;
      await sub?.cancel();
      try {
        channel?.sink.add(StompFrameCodec.encodeDisconnect());
      } catch (_) {}
      await channel?.sink.close();
    };

    return controller.stream;
  }

  void _dispatchMessage(
    StompFrame frame,
    StreamController<StompChatEvent> controller, {
    int? conversationId,
  }) {
    final dest = frame.headers['destination'] ?? '';
    if (dest.endsWith('/read') && conversationId != null) {
      controller.add(StompReadReceiptReceived(conversationId));
      return;
    }
    try {
      final map = jsonDecode(frame.body) as Map<String, dynamic>;
      if (dest.contains('/users/') && dest.endsWith('/conversations')) {
        controller.add(
          StompConversationUpdated(
            BookingConversationModel.fromJson(map).toEntity(),
          ),
        );
      } else {
        controller.add(
          StompMessageReceived(
            BookingChatMessageModel.fromJson(map).toEntity(),
          ),
        );
      }
    } catch (_) {}
  }
}
