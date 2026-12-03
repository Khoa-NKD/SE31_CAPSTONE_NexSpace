import 'dart:developer';

import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart';

/// try/catch DUY NHẤT cho lời gọi API: biến mọi lỗi thành [Result].
Future<Result<T>> guard<T>(Future<T> Function() run) async {
  try {
    return Ok(await run());
  } on DioException catch (e) {
    return Err(_fromDio(e));
  } on CheckedFromJsonException catch (e, s) {
    log('JSON không khớp model', error: e, stackTrace: s);
    return const Err(ParseFailure());
  } catch (e, s) {
    log('Lỗi không mong muốn', error: e, stackTrace: s);
    return const Err(UnknownFailure());
  }
}

Failure _fromDio(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionError:
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return const NetworkFailure();
    default:
      final status = e.response?.statusCode;
      final data = e.response?.data;
      final message = _extractMessage(data);

      if (status == 401) {
        return message != null
            ? UnauthorizedFailure(message)
            : const UnauthorizedFailure();
      }
      if (status == 409) {
        return message != null
            ? ConflictFailure(message)
            : const ConflictFailure();
      }

      return ServerFailure(
        message ?? 'Máy chủ đang gặp sự cố',
        statusCode: status,
        fieldErrors: _extractFieldErrors(data),
      );
  }
}

String? _extractMessage(Object? data) {
  if (data is Map && data['message'] is String) {
    final msg = (data['message'] as String).trim();
    if (msg.isNotEmpty) return msg;
  }
  return null;
}

Map<String, String> _extractFieldErrors(Object? data) {
  if (data is Map && data['errors'] is Map) {
    final raw = data['errors'] as Map;
    return {
      for (final entry in raw.entries)
        if (entry.key is String && entry.value != null)
          entry.key as String: entry.value.toString(),
    };
  }
  return const {};
}
