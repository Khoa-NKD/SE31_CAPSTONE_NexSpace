import 'package:json_annotation/json_annotation.dart';

part 'paged_response.g.dart';

/// Khớp `PageResponseDTO<T>` của NexSpace Backend (`content`/`listObjects`, 1-based `page`).
@JsonSerializable(genericArgumentFactories: true, createToJson: false)
class PagedResponse<T> {
  const PagedResponse({
    this.content = const [],
    this.listObjects = const [],
    this.pageNumber = 1,
    this.page = 1,
    this.pageSize = 10,
    this.size = 10,
    this.totalRecords = 0,
    this.totalElements = 0,
    this.totalPages = 0,
    this.hasNext = false,
    this.hasPrevious = false,
  });

  factory PagedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$PagedResponseFromJson(json, fromJsonT);

  final List<T> content;
  final List<T> listObjects;
  final int pageNumber;
  final int page;
  final int pageSize;
  final int size;
  final int totalRecords;
  final int totalElements;
  final int totalPages;
  final bool hasNext;
  final bool hasPrevious;

  List<T> get items => content.isNotEmpty ? content : listObjects;
  int get currentPage => page > 0 ? page : pageNumber;
  int get limit => size > 0 ? size : pageSize;
  int get total => totalElements > 0 ? totalElements : totalRecords;
}
