// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_bookings_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MyBookingsState {

 BookingStatus? get statusFilter; List<BookingRecord> get items; List<BankOption> get banks; int get page; int get totalElements; bool get hasNext; bool get isLoading; bool get isLoadingMore; bool get isCancelling; String? get infoMessage; String? get errorMessage;
/// Create a copy of MyBookingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyBookingsStateCopyWith<MyBookingsState> get copyWith => _$MyBookingsStateCopyWithImpl<MyBookingsState>(this as MyBookingsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyBookingsState&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&const DeepCollectionEquality().equals(other.items, items)&&const DeepCollectionEquality().equals(other.banks, banks)&&(identical(other.page, page) || other.page == page)&&(identical(other.totalElements, totalElements) || other.totalElements == totalElements)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.isCancelling, isCancelling) || other.isCancelling == isCancelling)&&(identical(other.infoMessage, infoMessage) || other.infoMessage == infoMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,statusFilter,const DeepCollectionEquality().hash(items),const DeepCollectionEquality().hash(banks),page,totalElements,hasNext,isLoading,isLoadingMore,isCancelling,infoMessage,errorMessage);

@override
String toString() {
  return 'MyBookingsState(statusFilter: $statusFilter, items: $items, banks: $banks, page: $page, totalElements: $totalElements, hasNext: $hasNext, isLoading: $isLoading, isLoadingMore: $isLoadingMore, isCancelling: $isCancelling, infoMessage: $infoMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $MyBookingsStateCopyWith<$Res>  {
  factory $MyBookingsStateCopyWith(MyBookingsState value, $Res Function(MyBookingsState) _then) = _$MyBookingsStateCopyWithImpl;
@useResult
$Res call({
 BookingStatus? statusFilter, List<BookingRecord> items, List<BankOption> banks, int page, int totalElements, bool hasNext, bool isLoading, bool isLoadingMore, bool isCancelling, String? infoMessage, String? errorMessage
});




}
/// @nodoc
class _$MyBookingsStateCopyWithImpl<$Res>
    implements $MyBookingsStateCopyWith<$Res> {
  _$MyBookingsStateCopyWithImpl(this._self, this._then);

  final MyBookingsState _self;
  final $Res Function(MyBookingsState) _then;

/// Create a copy of MyBookingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? statusFilter = freezed,Object? items = null,Object? banks = null,Object? page = null,Object? totalElements = null,Object? hasNext = null,Object? isLoading = null,Object? isLoadingMore = null,Object? isCancelling = null,Object? infoMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
statusFilter: freezed == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as BookingStatus?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<BookingRecord>,banks: null == banks ? _self.banks : banks // ignore: cast_nullable_to_non_nullable
as List<BankOption>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,totalElements: null == totalElements ? _self.totalElements : totalElements // ignore: cast_nullable_to_non_nullable
as int,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,isCancelling: null == isCancelling ? _self.isCancelling : isCancelling // ignore: cast_nullable_to_non_nullable
as bool,infoMessage: freezed == infoMessage ? _self.infoMessage : infoMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MyBookingsState].
extension MyBookingsStatePatterns on MyBookingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MyBookingsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MyBookingsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MyBookingsState value)  $default,){
final _that = this;
switch (_that) {
case _MyBookingsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MyBookingsState value)?  $default,){
final _that = this;
switch (_that) {
case _MyBookingsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BookingStatus? statusFilter,  List<BookingRecord> items,  List<BankOption> banks,  int page,  int totalElements,  bool hasNext,  bool isLoading,  bool isLoadingMore,  bool isCancelling,  String? infoMessage,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MyBookingsState() when $default != null:
return $default(_that.statusFilter,_that.items,_that.banks,_that.page,_that.totalElements,_that.hasNext,_that.isLoading,_that.isLoadingMore,_that.isCancelling,_that.infoMessage,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BookingStatus? statusFilter,  List<BookingRecord> items,  List<BankOption> banks,  int page,  int totalElements,  bool hasNext,  bool isLoading,  bool isLoadingMore,  bool isCancelling,  String? infoMessage,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _MyBookingsState():
return $default(_that.statusFilter,_that.items,_that.banks,_that.page,_that.totalElements,_that.hasNext,_that.isLoading,_that.isLoadingMore,_that.isCancelling,_that.infoMessage,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BookingStatus? statusFilter,  List<BookingRecord> items,  List<BankOption> banks,  int page,  int totalElements,  bool hasNext,  bool isLoading,  bool isLoadingMore,  bool isCancelling,  String? infoMessage,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _MyBookingsState() when $default != null:
return $default(_that.statusFilter,_that.items,_that.banks,_that.page,_that.totalElements,_that.hasNext,_that.isLoading,_that.isLoadingMore,_that.isCancelling,_that.infoMessage,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _MyBookingsState implements MyBookingsState {
  const _MyBookingsState({this.statusFilter, final  List<BookingRecord> items = const <BookingRecord>[], final  List<BankOption> banks = const <BankOption>[], this.page = 1, this.totalElements = 0, this.hasNext = false, this.isLoading = false, this.isLoadingMore = false, this.isCancelling = false, this.infoMessage, this.errorMessage}): _items = items,_banks = banks;
  

@override final  BookingStatus? statusFilter;
 final  List<BookingRecord> _items;
@override@JsonKey() List<BookingRecord> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<BankOption> _banks;
@override@JsonKey() List<BankOption> get banks {
  if (_banks is EqualUnmodifiableListView) return _banks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_banks);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  int totalElements;
@override@JsonKey() final  bool hasNext;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isLoadingMore;
@override@JsonKey() final  bool isCancelling;
@override final  String? infoMessage;
@override final  String? errorMessage;

/// Create a copy of MyBookingsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MyBookingsStateCopyWith<_MyBookingsState> get copyWith => __$MyBookingsStateCopyWithImpl<_MyBookingsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyBookingsState&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&const DeepCollectionEquality().equals(other._items, _items)&&const DeepCollectionEquality().equals(other._banks, _banks)&&(identical(other.page, page) || other.page == page)&&(identical(other.totalElements, totalElements) || other.totalElements == totalElements)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.isCancelling, isCancelling) || other.isCancelling == isCancelling)&&(identical(other.infoMessage, infoMessage) || other.infoMessage == infoMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,statusFilter,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_banks),page,totalElements,hasNext,isLoading,isLoadingMore,isCancelling,infoMessage,errorMessage);

@override
String toString() {
  return 'MyBookingsState(statusFilter: $statusFilter, items: $items, banks: $banks, page: $page, totalElements: $totalElements, hasNext: $hasNext, isLoading: $isLoading, isLoadingMore: $isLoadingMore, isCancelling: $isCancelling, infoMessage: $infoMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$MyBookingsStateCopyWith<$Res> implements $MyBookingsStateCopyWith<$Res> {
  factory _$MyBookingsStateCopyWith(_MyBookingsState value, $Res Function(_MyBookingsState) _then) = __$MyBookingsStateCopyWithImpl;
@override @useResult
$Res call({
 BookingStatus? statusFilter, List<BookingRecord> items, List<BankOption> banks, int page, int totalElements, bool hasNext, bool isLoading, bool isLoadingMore, bool isCancelling, String? infoMessage, String? errorMessage
});




}
/// @nodoc
class __$MyBookingsStateCopyWithImpl<$Res>
    implements _$MyBookingsStateCopyWith<$Res> {
  __$MyBookingsStateCopyWithImpl(this._self, this._then);

  final _MyBookingsState _self;
  final $Res Function(_MyBookingsState) _then;

/// Create a copy of MyBookingsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? statusFilter = freezed,Object? items = null,Object? banks = null,Object? page = null,Object? totalElements = null,Object? hasNext = null,Object? isLoading = null,Object? isLoadingMore = null,Object? isCancelling = null,Object? infoMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_MyBookingsState(
statusFilter: freezed == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as BookingStatus?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<BookingRecord>,banks: null == banks ? _self._banks : banks // ignore: cast_nullable_to_non_nullable
as List<BankOption>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,totalElements: null == totalElements ? _self.totalElements : totalElements // ignore: cast_nullable_to_non_nullable
as int,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,isCancelling: null == isCancelling ? _self.isCancelling : isCancelling // ignore: cast_nullable_to_non_nullable
as bool,infoMessage: freezed == infoMessage ? _self.infoMessage : infoMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
