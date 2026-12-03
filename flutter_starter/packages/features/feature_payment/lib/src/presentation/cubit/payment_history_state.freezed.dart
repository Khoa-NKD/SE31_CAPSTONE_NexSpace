// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_history_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaymentHistoryState {

 List<PaymentTransaction> get items; PaymentStatus? get statusFilter; int get page; int get totalElements; bool get hasNext; bool get isLoading; bool get isLoadingMore; bool get isDownloading; String? get infoMessage; String? get errorMessage;
/// Create a copy of PaymentHistoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentHistoryStateCopyWith<PaymentHistoryState> get copyWith => _$PaymentHistoryStateCopyWithImpl<PaymentHistoryState>(this as PaymentHistoryState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentHistoryState&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&(identical(other.page, page) || other.page == page)&&(identical(other.totalElements, totalElements) || other.totalElements == totalElements)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.isDownloading, isDownloading) || other.isDownloading == isDownloading)&&(identical(other.infoMessage, infoMessage) || other.infoMessage == infoMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),statusFilter,page,totalElements,hasNext,isLoading,isLoadingMore,isDownloading,infoMessage,errorMessage);

@override
String toString() {
  return 'PaymentHistoryState(items: $items, statusFilter: $statusFilter, page: $page, totalElements: $totalElements, hasNext: $hasNext, isLoading: $isLoading, isLoadingMore: $isLoadingMore, isDownloading: $isDownloading, infoMessage: $infoMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $PaymentHistoryStateCopyWith<$Res>  {
  factory $PaymentHistoryStateCopyWith(PaymentHistoryState value, $Res Function(PaymentHistoryState) _then) = _$PaymentHistoryStateCopyWithImpl;
@useResult
$Res call({
 List<PaymentTransaction> items, PaymentStatus? statusFilter, int page, int totalElements, bool hasNext, bool isLoading, bool isLoadingMore, bool isDownloading, String? infoMessage, String? errorMessage
});




}
/// @nodoc
class _$PaymentHistoryStateCopyWithImpl<$Res>
    implements $PaymentHistoryStateCopyWith<$Res> {
  _$PaymentHistoryStateCopyWithImpl(this._self, this._then);

  final PaymentHistoryState _self;
  final $Res Function(PaymentHistoryState) _then;

/// Create a copy of PaymentHistoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? statusFilter = freezed,Object? page = null,Object? totalElements = null,Object? hasNext = null,Object? isLoading = null,Object? isLoadingMore = null,Object? isDownloading = null,Object? infoMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<PaymentTransaction>,statusFilter: freezed == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as PaymentStatus?,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,totalElements: null == totalElements ? _self.totalElements : totalElements // ignore: cast_nullable_to_non_nullable
as int,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,isDownloading: null == isDownloading ? _self.isDownloading : isDownloading // ignore: cast_nullable_to_non_nullable
as bool,infoMessage: freezed == infoMessage ? _self.infoMessage : infoMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentHistoryState].
extension PaymentHistoryStatePatterns on PaymentHistoryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentHistoryState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentHistoryState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentHistoryState value)  $default,){
final _that = this;
switch (_that) {
case _PaymentHistoryState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentHistoryState value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentHistoryState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PaymentTransaction> items,  PaymentStatus? statusFilter,  int page,  int totalElements,  bool hasNext,  bool isLoading,  bool isLoadingMore,  bool isDownloading,  String? infoMessage,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentHistoryState() when $default != null:
return $default(_that.items,_that.statusFilter,_that.page,_that.totalElements,_that.hasNext,_that.isLoading,_that.isLoadingMore,_that.isDownloading,_that.infoMessage,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PaymentTransaction> items,  PaymentStatus? statusFilter,  int page,  int totalElements,  bool hasNext,  bool isLoading,  bool isLoadingMore,  bool isDownloading,  String? infoMessage,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _PaymentHistoryState():
return $default(_that.items,_that.statusFilter,_that.page,_that.totalElements,_that.hasNext,_that.isLoading,_that.isLoadingMore,_that.isDownloading,_that.infoMessage,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PaymentTransaction> items,  PaymentStatus? statusFilter,  int page,  int totalElements,  bool hasNext,  bool isLoading,  bool isLoadingMore,  bool isDownloading,  String? infoMessage,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _PaymentHistoryState() when $default != null:
return $default(_that.items,_that.statusFilter,_that.page,_that.totalElements,_that.hasNext,_that.isLoading,_that.isLoadingMore,_that.isDownloading,_that.infoMessage,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _PaymentHistoryState implements PaymentHistoryState {
  const _PaymentHistoryState({final  List<PaymentTransaction> items = const [], this.statusFilter, this.page = 1, this.totalElements = 0, this.hasNext = false, this.isLoading = true, this.isLoadingMore = false, this.isDownloading = false, this.infoMessage, this.errorMessage}): _items = items;
  

 final  List<PaymentTransaction> _items;
@override@JsonKey() List<PaymentTransaction> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  PaymentStatus? statusFilter;
@override@JsonKey() final  int page;
@override@JsonKey() final  int totalElements;
@override@JsonKey() final  bool hasNext;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isLoadingMore;
@override@JsonKey() final  bool isDownloading;
@override final  String? infoMessage;
@override final  String? errorMessage;

/// Create a copy of PaymentHistoryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentHistoryStateCopyWith<_PaymentHistoryState> get copyWith => __$PaymentHistoryStateCopyWithImpl<_PaymentHistoryState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentHistoryState&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&(identical(other.page, page) || other.page == page)&&(identical(other.totalElements, totalElements) || other.totalElements == totalElements)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.isDownloading, isDownloading) || other.isDownloading == isDownloading)&&(identical(other.infoMessage, infoMessage) || other.infoMessage == infoMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),statusFilter,page,totalElements,hasNext,isLoading,isLoadingMore,isDownloading,infoMessage,errorMessage);

@override
String toString() {
  return 'PaymentHistoryState(items: $items, statusFilter: $statusFilter, page: $page, totalElements: $totalElements, hasNext: $hasNext, isLoading: $isLoading, isLoadingMore: $isLoadingMore, isDownloading: $isDownloading, infoMessage: $infoMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$PaymentHistoryStateCopyWith<$Res> implements $PaymentHistoryStateCopyWith<$Res> {
  factory _$PaymentHistoryStateCopyWith(_PaymentHistoryState value, $Res Function(_PaymentHistoryState) _then) = __$PaymentHistoryStateCopyWithImpl;
@override @useResult
$Res call({
 List<PaymentTransaction> items, PaymentStatus? statusFilter, int page, int totalElements, bool hasNext, bool isLoading, bool isLoadingMore, bool isDownloading, String? infoMessage, String? errorMessage
});




}
/// @nodoc
class __$PaymentHistoryStateCopyWithImpl<$Res>
    implements _$PaymentHistoryStateCopyWith<$Res> {
  __$PaymentHistoryStateCopyWithImpl(this._self, this._then);

  final _PaymentHistoryState _self;
  final $Res Function(_PaymentHistoryState) _then;

/// Create a copy of PaymentHistoryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? statusFilter = freezed,Object? page = null,Object? totalElements = null,Object? hasNext = null,Object? isLoading = null,Object? isLoadingMore = null,Object? isDownloading = null,Object? infoMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_PaymentHistoryState(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<PaymentTransaction>,statusFilter: freezed == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as PaymentStatus?,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,totalElements: null == totalElements ? _self.totalElements : totalElements // ignore: cast_nullable_to_non_nullable
as int,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,isDownloading: null == isDownloading ? _self.isDownloading : isDownloading // ignore: cast_nullable_to_non_nullable
as bool,infoMessage: freezed == infoMessage ? _self.infoMessage : infoMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
