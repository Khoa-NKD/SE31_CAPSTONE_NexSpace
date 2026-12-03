// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paged_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PagedResponse<T> _$PagedResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => $checkedCreate('PagedResponse', json, ($checkedConvert) {
  final val = PagedResponse<T>(
    content: $checkedConvert(
      'content',
      (v) => (v as List<dynamic>?)?.map(fromJsonT).toList() ?? const [],
    ),
    listObjects: $checkedConvert(
      'listObjects',
      (v) => (v as List<dynamic>?)?.map(fromJsonT).toList() ?? const [],
    ),
    pageNumber: $checkedConvert('pageNumber', (v) => (v as num?)?.toInt() ?? 1),
    page: $checkedConvert('page', (v) => (v as num?)?.toInt() ?? 1),
    pageSize: $checkedConvert('pageSize', (v) => (v as num?)?.toInt() ?? 10),
    size: $checkedConvert('size', (v) => (v as num?)?.toInt() ?? 10),
    totalRecords: $checkedConvert(
      'totalRecords',
      (v) => (v as num?)?.toInt() ?? 0,
    ),
    totalElements: $checkedConvert(
      'totalElements',
      (v) => (v as num?)?.toInt() ?? 0,
    ),
    totalPages: $checkedConvert('totalPages', (v) => (v as num?)?.toInt() ?? 0),
    hasNext: $checkedConvert('hasNext', (v) => v as bool? ?? false),
    hasPrevious: $checkedConvert('hasPrevious', (v) => v as bool? ?? false),
  );
  return val;
});
