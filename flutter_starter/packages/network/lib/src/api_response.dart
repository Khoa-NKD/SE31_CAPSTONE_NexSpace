import 'package:json_annotation/json_annotation.dart';

part 'api_response.g.dart';

/// Envelope thống nhất từ Spring Boot Backend:
/// `{ "success": true, "data": ..., "message": "...", "statusCode": 200, "errors": null }`.
@JsonSerializable(genericArgumentFactories: true, createToJson: false)
class ApiResponse<T> {
  const ApiResponse({
    required this.data,
    this.success = true,
    this.message,
    this.statusCode,
    this.errors,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$ApiResponseFromJson(json, fromJsonT);

  final bool success;
  final T data;
  final String? message;
  final int? statusCode;
  final Map<String, String>? errors;
}
