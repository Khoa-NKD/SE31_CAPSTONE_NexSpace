import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:feature_booking/src/domain/entities/floor_map.dart';

class AvailabilitySseClient {
  const AvailabilitySseClient(this._dio);

  final Dio _dio;

  Stream<AvailabilitySseEvent> streamForWorkspace(int workspaceId) {
    final controller = StreamController<AvailabilitySseEvent>();
    final cancelToken = CancelToken();

    () async {
      try {
        final response = await _dio.get<ResponseBody>(
          '/api/public/availability/stream',
          queryParameters: {'workspaceId': workspaceId},
          options: Options(
            responseType: ResponseType.stream,
            headers: const {'Accept': 'text/event-stream'},
          ),
          cancelToken: cancelToken,
        );

        final byteStream = response.data?.stream;
        if (byteStream == null) {
          await controller.close();
          return;
        }

        String? currentEvent;
        final dataBuffer = StringBuffer();

        final lineStream = byteStream
            .cast<List<int>>()
            .transform(utf8.decoder)
            .transform(const LineSplitter());

        await for (final line in lineStream) {
          if (controller.isClosed) break;
          if (line.isEmpty) {
            final rawData = dataBuffer.toString().trim();
            dataBuffer.clear();
            if (rawData.isNotEmpty) {
              final parsed = _parsePayload(currentEvent, rawData, workspaceId);
              if (parsed != null && !controller.isClosed) {
                controller.add(parsed);
              }
            }
            currentEvent = null;
            continue;
          }
          if (line.startsWith('event:')) {
            currentEvent = line.substring(6).trim();
          } else if (line.startsWith('data:')) {
            if (dataBuffer.isNotEmpty) dataBuffer.write('\n');
            dataBuffer.write(line.substring(5).trim());
          }
        }
      } catch (_) {
        // SSE stream disconnected or aborted — closed cleanly without throwing
      } finally {
        if (!controller.isClosed) {
          await controller.close();
        }
      }
    }();

    controller.onCancel = () {
      if (!cancelToken.isCancelled) {
        cancelToken.cancel('SSE listener closed');
      }
    };
    return controller.stream;
  }

  static AvailabilitySseEvent? _parsePayload(
    String? eventName,
    String rawData,
    int fallbackWorkspaceId,
  ) {
    if (eventName == 'INIT') {
      return AvailabilitySseEvent(
        workspaceId: fallbackWorkspaceId,
        eventType: 'INIT',
      );
    }
    try {
      final decoded = jsonDecode(rawData);
      if (decoded is! Map<String, dynamic>) return null;
      final resId = decoded['resourceId'];
      final wsId = decoded['workspaceId'];
      final rawState = decoded['state'] as String?;
      return AvailabilitySseEvent(
        workspaceId: wsId is num ? wsId.toInt() : fallbackWorkspaceId,
        resourceId: resId is num ? resId.toInt() : null,
        state: rawState == null ? null : _parseState(rawState),
        eventType: eventName ?? decoded['eventType'] as String?,
      );
    } catch (_) {
      return null;
    }
  }

  static AvailabilityStatus? _parseState(String raw) =>
      switch (raw.toUpperCase()) {
        'AVAILABLE' => AvailabilityStatus.available,
        'LOCKED' => AvailabilityStatus.locked,
        'HOLDING' => AvailabilityStatus.holding,
        'BOOKED' => AvailabilityStatus.booked,
        'DISABLED' => AvailabilityStatus.disabled,
        'MAINTENANCE' => AvailabilityStatus.maintenance,
        _ => null,
      };
}
