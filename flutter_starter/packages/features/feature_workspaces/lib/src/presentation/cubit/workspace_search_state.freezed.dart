// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workspace_search_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WorkspaceSearchState {

 WorkspaceSearchFilter get filter; SearchViewMode get viewMode; List<WorkspaceSummary> get items; int get totalElements; bool get hasNext; bool get isLoading; bool get isLoadingMore; bool get isLocating; bool get isSavingSearch; List<AmenityCatalogItem> get amenityCatalog; WorkspaceSuggestions? get suggestions; SearchCalendarResult? get calendar; WorkspaceSummary? get selectedMapWorkspace; String? get infoMessage; String? get errorMessage;
/// Create a copy of WorkspaceSearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceSearchStateCopyWith<WorkspaceSearchState> get copyWith => _$WorkspaceSearchStateCopyWithImpl<WorkspaceSearchState>(this as WorkspaceSearchState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceSearchState&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.viewMode, viewMode) || other.viewMode == viewMode)&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.totalElements, totalElements) || other.totalElements == totalElements)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.isLocating, isLocating) || other.isLocating == isLocating)&&(identical(other.isSavingSearch, isSavingSearch) || other.isSavingSearch == isSavingSearch)&&const DeepCollectionEquality().equals(other.amenityCatalog, amenityCatalog)&&(identical(other.suggestions, suggestions) || other.suggestions == suggestions)&&(identical(other.calendar, calendar) || other.calendar == calendar)&&(identical(other.selectedMapWorkspace, selectedMapWorkspace) || other.selectedMapWorkspace == selectedMapWorkspace)&&(identical(other.infoMessage, infoMessage) || other.infoMessage == infoMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,filter,viewMode,const DeepCollectionEquality().hash(items),totalElements,hasNext,isLoading,isLoadingMore,isLocating,isSavingSearch,const DeepCollectionEquality().hash(amenityCatalog),suggestions,calendar,selectedMapWorkspace,infoMessage,errorMessage);

@override
String toString() {
  return 'WorkspaceSearchState(filter: $filter, viewMode: $viewMode, items: $items, totalElements: $totalElements, hasNext: $hasNext, isLoading: $isLoading, isLoadingMore: $isLoadingMore, isLocating: $isLocating, isSavingSearch: $isSavingSearch, amenityCatalog: $amenityCatalog, suggestions: $suggestions, calendar: $calendar, selectedMapWorkspace: $selectedMapWorkspace, infoMessage: $infoMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $WorkspaceSearchStateCopyWith<$Res>  {
  factory $WorkspaceSearchStateCopyWith(WorkspaceSearchState value, $Res Function(WorkspaceSearchState) _then) = _$WorkspaceSearchStateCopyWithImpl;
@useResult
$Res call({
 WorkspaceSearchFilter filter, SearchViewMode viewMode, List<WorkspaceSummary> items, int totalElements, bool hasNext, bool isLoading, bool isLoadingMore, bool isLocating, bool isSavingSearch, List<AmenityCatalogItem> amenityCatalog, WorkspaceSuggestions? suggestions, SearchCalendarResult? calendar, WorkspaceSummary? selectedMapWorkspace, String? infoMessage, String? errorMessage
});


$WorkspaceSearchFilterCopyWith<$Res> get filter;$WorkspaceSuggestionsCopyWith<$Res>? get suggestions;$SearchCalendarResultCopyWith<$Res>? get calendar;$WorkspaceSummaryCopyWith<$Res>? get selectedMapWorkspace;

}
/// @nodoc
class _$WorkspaceSearchStateCopyWithImpl<$Res>
    implements $WorkspaceSearchStateCopyWith<$Res> {
  _$WorkspaceSearchStateCopyWithImpl(this._self, this._then);

  final WorkspaceSearchState _self;
  final $Res Function(WorkspaceSearchState) _then;

/// Create a copy of WorkspaceSearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filter = null,Object? viewMode = null,Object? items = null,Object? totalElements = null,Object? hasNext = null,Object? isLoading = null,Object? isLoadingMore = null,Object? isLocating = null,Object? isSavingSearch = null,Object? amenityCatalog = null,Object? suggestions = freezed,Object? calendar = freezed,Object? selectedMapWorkspace = freezed,Object? infoMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as WorkspaceSearchFilter,viewMode: null == viewMode ? _self.viewMode : viewMode // ignore: cast_nullable_to_non_nullable
as SearchViewMode,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<WorkspaceSummary>,totalElements: null == totalElements ? _self.totalElements : totalElements // ignore: cast_nullable_to_non_nullable
as int,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,isLocating: null == isLocating ? _self.isLocating : isLocating // ignore: cast_nullable_to_non_nullable
as bool,isSavingSearch: null == isSavingSearch ? _self.isSavingSearch : isSavingSearch // ignore: cast_nullable_to_non_nullable
as bool,amenityCatalog: null == amenityCatalog ? _self.amenityCatalog : amenityCatalog // ignore: cast_nullable_to_non_nullable
as List<AmenityCatalogItem>,suggestions: freezed == suggestions ? _self.suggestions : suggestions // ignore: cast_nullable_to_non_nullable
as WorkspaceSuggestions?,calendar: freezed == calendar ? _self.calendar : calendar // ignore: cast_nullable_to_non_nullable
as SearchCalendarResult?,selectedMapWorkspace: freezed == selectedMapWorkspace ? _self.selectedMapWorkspace : selectedMapWorkspace // ignore: cast_nullable_to_non_nullable
as WorkspaceSummary?,infoMessage: freezed == infoMessage ? _self.infoMessage : infoMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of WorkspaceSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkspaceSearchFilterCopyWith<$Res> get filter {
  
  return $WorkspaceSearchFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}/// Create a copy of WorkspaceSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkspaceSuggestionsCopyWith<$Res>? get suggestions {
    if (_self.suggestions == null) {
    return null;
  }

  return $WorkspaceSuggestionsCopyWith<$Res>(_self.suggestions!, (value) {
    return _then(_self.copyWith(suggestions: value));
  });
}/// Create a copy of WorkspaceSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SearchCalendarResultCopyWith<$Res>? get calendar {
    if (_self.calendar == null) {
    return null;
  }

  return $SearchCalendarResultCopyWith<$Res>(_self.calendar!, (value) {
    return _then(_self.copyWith(calendar: value));
  });
}/// Create a copy of WorkspaceSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkspaceSummaryCopyWith<$Res>? get selectedMapWorkspace {
    if (_self.selectedMapWorkspace == null) {
    return null;
  }

  return $WorkspaceSummaryCopyWith<$Res>(_self.selectedMapWorkspace!, (value) {
    return _then(_self.copyWith(selectedMapWorkspace: value));
  });
}
}


/// Adds pattern-matching-related methods to [WorkspaceSearchState].
extension WorkspaceSearchStatePatterns on WorkspaceSearchState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceSearchState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceSearchState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceSearchState value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceSearchState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceSearchState value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceSearchState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WorkspaceSearchFilter filter,  SearchViewMode viewMode,  List<WorkspaceSummary> items,  int totalElements,  bool hasNext,  bool isLoading,  bool isLoadingMore,  bool isLocating,  bool isSavingSearch,  List<AmenityCatalogItem> amenityCatalog,  WorkspaceSuggestions? suggestions,  SearchCalendarResult? calendar,  WorkspaceSummary? selectedMapWorkspace,  String? infoMessage,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceSearchState() when $default != null:
return $default(_that.filter,_that.viewMode,_that.items,_that.totalElements,_that.hasNext,_that.isLoading,_that.isLoadingMore,_that.isLocating,_that.isSavingSearch,_that.amenityCatalog,_that.suggestions,_that.calendar,_that.selectedMapWorkspace,_that.infoMessage,_that.errorMessage);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WorkspaceSearchFilter filter,  SearchViewMode viewMode,  List<WorkspaceSummary> items,  int totalElements,  bool hasNext,  bool isLoading,  bool isLoadingMore,  bool isLocating,  bool isSavingSearch,  List<AmenityCatalogItem> amenityCatalog,  WorkspaceSuggestions? suggestions,  SearchCalendarResult? calendar,  WorkspaceSummary? selectedMapWorkspace,  String? infoMessage,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceSearchState():
return $default(_that.filter,_that.viewMode,_that.items,_that.totalElements,_that.hasNext,_that.isLoading,_that.isLoadingMore,_that.isLocating,_that.isSavingSearch,_that.amenityCatalog,_that.suggestions,_that.calendar,_that.selectedMapWorkspace,_that.infoMessage,_that.errorMessage);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WorkspaceSearchFilter filter,  SearchViewMode viewMode,  List<WorkspaceSummary> items,  int totalElements,  bool hasNext,  bool isLoading,  bool isLoadingMore,  bool isLocating,  bool isSavingSearch,  List<AmenityCatalogItem> amenityCatalog,  WorkspaceSuggestions? suggestions,  SearchCalendarResult? calendar,  WorkspaceSummary? selectedMapWorkspace,  String? infoMessage,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceSearchState() when $default != null:
return $default(_that.filter,_that.viewMode,_that.items,_that.totalElements,_that.hasNext,_that.isLoading,_that.isLoadingMore,_that.isLocating,_that.isSavingSearch,_that.amenityCatalog,_that.suggestions,_that.calendar,_that.selectedMapWorkspace,_that.infoMessage,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceSearchState implements WorkspaceSearchState {
  const _WorkspaceSearchState({this.filter = const WorkspaceSearchFilter(), this.viewMode = SearchViewMode.list, final  List<WorkspaceSummary> items = const <WorkspaceSummary>[], this.totalElements = 0, this.hasNext = false, this.isLoading = false, this.isLoadingMore = false, this.isLocating = false, this.isSavingSearch = false, final  List<AmenityCatalogItem> amenityCatalog = const <AmenityCatalogItem>[], this.suggestions, this.calendar, this.selectedMapWorkspace, this.infoMessage, this.errorMessage}): _items = items,_amenityCatalog = amenityCatalog;
  

@override@JsonKey() final  WorkspaceSearchFilter filter;
@override@JsonKey() final  SearchViewMode viewMode;
 final  List<WorkspaceSummary> _items;
@override@JsonKey() List<WorkspaceSummary> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int totalElements;
@override@JsonKey() final  bool hasNext;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isLoadingMore;
@override@JsonKey() final  bool isLocating;
@override@JsonKey() final  bool isSavingSearch;
 final  List<AmenityCatalogItem> _amenityCatalog;
@override@JsonKey() List<AmenityCatalogItem> get amenityCatalog {
  if (_amenityCatalog is EqualUnmodifiableListView) return _amenityCatalog;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_amenityCatalog);
}

@override final  WorkspaceSuggestions? suggestions;
@override final  SearchCalendarResult? calendar;
@override final  WorkspaceSummary? selectedMapWorkspace;
@override final  String? infoMessage;
@override final  String? errorMessage;

/// Create a copy of WorkspaceSearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceSearchStateCopyWith<_WorkspaceSearchState> get copyWith => __$WorkspaceSearchStateCopyWithImpl<_WorkspaceSearchState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceSearchState&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.viewMode, viewMode) || other.viewMode == viewMode)&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.totalElements, totalElements) || other.totalElements == totalElements)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.isLocating, isLocating) || other.isLocating == isLocating)&&(identical(other.isSavingSearch, isSavingSearch) || other.isSavingSearch == isSavingSearch)&&const DeepCollectionEquality().equals(other._amenityCatalog, _amenityCatalog)&&(identical(other.suggestions, suggestions) || other.suggestions == suggestions)&&(identical(other.calendar, calendar) || other.calendar == calendar)&&(identical(other.selectedMapWorkspace, selectedMapWorkspace) || other.selectedMapWorkspace == selectedMapWorkspace)&&(identical(other.infoMessage, infoMessage) || other.infoMessage == infoMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,filter,viewMode,const DeepCollectionEquality().hash(_items),totalElements,hasNext,isLoading,isLoadingMore,isLocating,isSavingSearch,const DeepCollectionEquality().hash(_amenityCatalog),suggestions,calendar,selectedMapWorkspace,infoMessage,errorMessage);

@override
String toString() {
  return 'WorkspaceSearchState(filter: $filter, viewMode: $viewMode, items: $items, totalElements: $totalElements, hasNext: $hasNext, isLoading: $isLoading, isLoadingMore: $isLoadingMore, isLocating: $isLocating, isSavingSearch: $isSavingSearch, amenityCatalog: $amenityCatalog, suggestions: $suggestions, calendar: $calendar, selectedMapWorkspace: $selectedMapWorkspace, infoMessage: $infoMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceSearchStateCopyWith<$Res> implements $WorkspaceSearchStateCopyWith<$Res> {
  factory _$WorkspaceSearchStateCopyWith(_WorkspaceSearchState value, $Res Function(_WorkspaceSearchState) _then) = __$WorkspaceSearchStateCopyWithImpl;
@override @useResult
$Res call({
 WorkspaceSearchFilter filter, SearchViewMode viewMode, List<WorkspaceSummary> items, int totalElements, bool hasNext, bool isLoading, bool isLoadingMore, bool isLocating, bool isSavingSearch, List<AmenityCatalogItem> amenityCatalog, WorkspaceSuggestions? suggestions, SearchCalendarResult? calendar, WorkspaceSummary? selectedMapWorkspace, String? infoMessage, String? errorMessage
});


@override $WorkspaceSearchFilterCopyWith<$Res> get filter;@override $WorkspaceSuggestionsCopyWith<$Res>? get suggestions;@override $SearchCalendarResultCopyWith<$Res>? get calendar;@override $WorkspaceSummaryCopyWith<$Res>? get selectedMapWorkspace;

}
/// @nodoc
class __$WorkspaceSearchStateCopyWithImpl<$Res>
    implements _$WorkspaceSearchStateCopyWith<$Res> {
  __$WorkspaceSearchStateCopyWithImpl(this._self, this._then);

  final _WorkspaceSearchState _self;
  final $Res Function(_WorkspaceSearchState) _then;

/// Create a copy of WorkspaceSearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filter = null,Object? viewMode = null,Object? items = null,Object? totalElements = null,Object? hasNext = null,Object? isLoading = null,Object? isLoadingMore = null,Object? isLocating = null,Object? isSavingSearch = null,Object? amenityCatalog = null,Object? suggestions = freezed,Object? calendar = freezed,Object? selectedMapWorkspace = freezed,Object? infoMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_WorkspaceSearchState(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as WorkspaceSearchFilter,viewMode: null == viewMode ? _self.viewMode : viewMode // ignore: cast_nullable_to_non_nullable
as SearchViewMode,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<WorkspaceSummary>,totalElements: null == totalElements ? _self.totalElements : totalElements // ignore: cast_nullable_to_non_nullable
as int,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,isLocating: null == isLocating ? _self.isLocating : isLocating // ignore: cast_nullable_to_non_nullable
as bool,isSavingSearch: null == isSavingSearch ? _self.isSavingSearch : isSavingSearch // ignore: cast_nullable_to_non_nullable
as bool,amenityCatalog: null == amenityCatalog ? _self._amenityCatalog : amenityCatalog // ignore: cast_nullable_to_non_nullable
as List<AmenityCatalogItem>,suggestions: freezed == suggestions ? _self.suggestions : suggestions // ignore: cast_nullable_to_non_nullable
as WorkspaceSuggestions?,calendar: freezed == calendar ? _self.calendar : calendar // ignore: cast_nullable_to_non_nullable
as SearchCalendarResult?,selectedMapWorkspace: freezed == selectedMapWorkspace ? _self.selectedMapWorkspace : selectedMapWorkspace // ignore: cast_nullable_to_non_nullable
as WorkspaceSummary?,infoMessage: freezed == infoMessage ? _self.infoMessage : infoMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of WorkspaceSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkspaceSearchFilterCopyWith<$Res> get filter {
  
  return $WorkspaceSearchFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}/// Create a copy of WorkspaceSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkspaceSuggestionsCopyWith<$Res>? get suggestions {
    if (_self.suggestions == null) {
    return null;
  }

  return $WorkspaceSuggestionsCopyWith<$Res>(_self.suggestions!, (value) {
    return _then(_self.copyWith(suggestions: value));
  });
}/// Create a copy of WorkspaceSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SearchCalendarResultCopyWith<$Res>? get calendar {
    if (_self.calendar == null) {
    return null;
  }

  return $SearchCalendarResultCopyWith<$Res>(_self.calendar!, (value) {
    return _then(_self.copyWith(calendar: value));
  });
}/// Create a copy of WorkspaceSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkspaceSummaryCopyWith<$Res>? get selectedMapWorkspace {
    if (_self.selectedMapWorkspace == null) {
    return null;
  }

  return $WorkspaceSummaryCopyWith<$Res>(_self.selectedMapWorkspace!, (value) {
    return _then(_self.copyWith(selectedMapWorkspace: value));
  });
}
}

// dart format on
