// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_inbox_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChatInboxState {

 List<BookingConversation> get items; int get page; int get totalElements; bool get hasNext; bool get isLoading; bool get isLoadingMore; bool get isSocketConnected; String? get errorMessage;
/// Create a copy of ChatInboxState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatInboxStateCopyWith<ChatInboxState> get copyWith => _$ChatInboxStateCopyWithImpl<ChatInboxState>(this as ChatInboxState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatInboxState&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.page, page) || other.page == page)&&(identical(other.totalElements, totalElements) || other.totalElements == totalElements)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.isSocketConnected, isSocketConnected) || other.isSocketConnected == isSocketConnected)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),page,totalElements,hasNext,isLoading,isLoadingMore,isSocketConnected,errorMessage);

@override
String toString() {
  return 'ChatInboxState(items: $items, page: $page, totalElements: $totalElements, hasNext: $hasNext, isLoading: $isLoading, isLoadingMore: $isLoadingMore, isSocketConnected: $isSocketConnected, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $ChatInboxStateCopyWith<$Res>  {
  factory $ChatInboxStateCopyWith(ChatInboxState value, $Res Function(ChatInboxState) _then) = _$ChatInboxStateCopyWithImpl;
@useResult
$Res call({
 List<BookingConversation> items, int page, int totalElements, bool hasNext, bool isLoading, bool isLoadingMore, bool isSocketConnected, String? errorMessage
});




}
/// @nodoc
class _$ChatInboxStateCopyWithImpl<$Res>
    implements $ChatInboxStateCopyWith<$Res> {
  _$ChatInboxStateCopyWithImpl(this._self, this._then);

  final ChatInboxState _self;
  final $Res Function(ChatInboxState) _then;

/// Create a copy of ChatInboxState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? page = null,Object? totalElements = null,Object? hasNext = null,Object? isLoading = null,Object? isLoadingMore = null,Object? isSocketConnected = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<BookingConversation>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,totalElements: null == totalElements ? _self.totalElements : totalElements // ignore: cast_nullable_to_non_nullable
as int,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,isSocketConnected: null == isSocketConnected ? _self.isSocketConnected : isSocketConnected // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatInboxState].
extension ChatInboxStatePatterns on ChatInboxState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatInboxState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatInboxState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatInboxState value)  $default,){
final _that = this;
switch (_that) {
case _ChatInboxState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatInboxState value)?  $default,){
final _that = this;
switch (_that) {
case _ChatInboxState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<BookingConversation> items,  int page,  int totalElements,  bool hasNext,  bool isLoading,  bool isLoadingMore,  bool isSocketConnected,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatInboxState() when $default != null:
return $default(_that.items,_that.page,_that.totalElements,_that.hasNext,_that.isLoading,_that.isLoadingMore,_that.isSocketConnected,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<BookingConversation> items,  int page,  int totalElements,  bool hasNext,  bool isLoading,  bool isLoadingMore,  bool isSocketConnected,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _ChatInboxState():
return $default(_that.items,_that.page,_that.totalElements,_that.hasNext,_that.isLoading,_that.isLoadingMore,_that.isSocketConnected,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<BookingConversation> items,  int page,  int totalElements,  bool hasNext,  bool isLoading,  bool isLoadingMore,  bool isSocketConnected,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ChatInboxState() when $default != null:
return $default(_that.items,_that.page,_that.totalElements,_that.hasNext,_that.isLoading,_that.isLoadingMore,_that.isSocketConnected,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ChatInboxState implements ChatInboxState {
  const _ChatInboxState({final  List<BookingConversation> items = const [], this.page = 1, this.totalElements = 0, this.hasNext = false, this.isLoading = true, this.isLoadingMore = false, this.isSocketConnected = false, this.errorMessage}): _items = items;
  

 final  List<BookingConversation> _items;
@override@JsonKey() List<BookingConversation> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  int totalElements;
@override@JsonKey() final  bool hasNext;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isLoadingMore;
@override@JsonKey() final  bool isSocketConnected;
@override final  String? errorMessage;

/// Create a copy of ChatInboxState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatInboxStateCopyWith<_ChatInboxState> get copyWith => __$ChatInboxStateCopyWithImpl<_ChatInboxState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatInboxState&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.page, page) || other.page == page)&&(identical(other.totalElements, totalElements) || other.totalElements == totalElements)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.isSocketConnected, isSocketConnected) || other.isSocketConnected == isSocketConnected)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),page,totalElements,hasNext,isLoading,isLoadingMore,isSocketConnected,errorMessage);

@override
String toString() {
  return 'ChatInboxState(items: $items, page: $page, totalElements: $totalElements, hasNext: $hasNext, isLoading: $isLoading, isLoadingMore: $isLoadingMore, isSocketConnected: $isSocketConnected, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ChatInboxStateCopyWith<$Res> implements $ChatInboxStateCopyWith<$Res> {
  factory _$ChatInboxStateCopyWith(_ChatInboxState value, $Res Function(_ChatInboxState) _then) = __$ChatInboxStateCopyWithImpl;
@override @useResult
$Res call({
 List<BookingConversation> items, int page, int totalElements, bool hasNext, bool isLoading, bool isLoadingMore, bool isSocketConnected, String? errorMessage
});




}
/// @nodoc
class __$ChatInboxStateCopyWithImpl<$Res>
    implements _$ChatInboxStateCopyWith<$Res> {
  __$ChatInboxStateCopyWithImpl(this._self, this._then);

  final _ChatInboxState _self;
  final $Res Function(_ChatInboxState) _then;

/// Create a copy of ChatInboxState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? page = null,Object? totalElements = null,Object? hasNext = null,Object? isLoading = null,Object? isLoadingMore = null,Object? isSocketConnected = null,Object? errorMessage = freezed,}) {
  return _then(_ChatInboxState(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<BookingConversation>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,totalElements: null == totalElements ? _self.totalElements : totalElements // ignore: cast_nullable_to_non_nullable
as int,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,isSocketConnected: null == isSocketConnected ? _self.isSocketConnected : isSocketConnected // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
