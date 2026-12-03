// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_refunds_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MyRefundsState {

 RefundStatus? get statusFilter; List<RefundRequestRecord> get items; List<BankOption> get banks; bool get isLoading; bool get isSubmitting; String? get infoMessage; String? get errorMessage;
/// Create a copy of MyRefundsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyRefundsStateCopyWith<MyRefundsState> get copyWith => _$MyRefundsStateCopyWithImpl<MyRefundsState>(this as MyRefundsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyRefundsState&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&const DeepCollectionEquality().equals(other.items, items)&&const DeepCollectionEquality().equals(other.banks, banks)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.infoMessage, infoMessage) || other.infoMessage == infoMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,statusFilter,const DeepCollectionEquality().hash(items),const DeepCollectionEquality().hash(banks),isLoading,isSubmitting,infoMessage,errorMessage);

@override
String toString() {
  return 'MyRefundsState(statusFilter: $statusFilter, items: $items, banks: $banks, isLoading: $isLoading, isSubmitting: $isSubmitting, infoMessage: $infoMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $MyRefundsStateCopyWith<$Res>  {
  factory $MyRefundsStateCopyWith(MyRefundsState value, $Res Function(MyRefundsState) _then) = _$MyRefundsStateCopyWithImpl;
@useResult
$Res call({
 RefundStatus? statusFilter, List<RefundRequestRecord> items, List<BankOption> banks, bool isLoading, bool isSubmitting, String? infoMessage, String? errorMessage
});




}
/// @nodoc
class _$MyRefundsStateCopyWithImpl<$Res>
    implements $MyRefundsStateCopyWith<$Res> {
  _$MyRefundsStateCopyWithImpl(this._self, this._then);

  final MyRefundsState _self;
  final $Res Function(MyRefundsState) _then;

/// Create a copy of MyRefundsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? statusFilter = freezed,Object? items = null,Object? banks = null,Object? isLoading = null,Object? isSubmitting = null,Object? infoMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
statusFilter: freezed == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as RefundStatus?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<RefundRequestRecord>,banks: null == banks ? _self.banks : banks // ignore: cast_nullable_to_non_nullable
as List<BankOption>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,infoMessage: freezed == infoMessage ? _self.infoMessage : infoMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MyRefundsState].
extension MyRefundsStatePatterns on MyRefundsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MyRefundsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MyRefundsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MyRefundsState value)  $default,){
final _that = this;
switch (_that) {
case _MyRefundsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MyRefundsState value)?  $default,){
final _that = this;
switch (_that) {
case _MyRefundsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RefundStatus? statusFilter,  List<RefundRequestRecord> items,  List<BankOption> banks,  bool isLoading,  bool isSubmitting,  String? infoMessage,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MyRefundsState() when $default != null:
return $default(_that.statusFilter,_that.items,_that.banks,_that.isLoading,_that.isSubmitting,_that.infoMessage,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RefundStatus? statusFilter,  List<RefundRequestRecord> items,  List<BankOption> banks,  bool isLoading,  bool isSubmitting,  String? infoMessage,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _MyRefundsState():
return $default(_that.statusFilter,_that.items,_that.banks,_that.isLoading,_that.isSubmitting,_that.infoMessage,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RefundStatus? statusFilter,  List<RefundRequestRecord> items,  List<BankOption> banks,  bool isLoading,  bool isSubmitting,  String? infoMessage,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _MyRefundsState() when $default != null:
return $default(_that.statusFilter,_that.items,_that.banks,_that.isLoading,_that.isSubmitting,_that.infoMessage,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _MyRefundsState implements MyRefundsState {
  const _MyRefundsState({this.statusFilter, final  List<RefundRequestRecord> items = const <RefundRequestRecord>[], final  List<BankOption> banks = const <BankOption>[], this.isLoading = false, this.isSubmitting = false, this.infoMessage, this.errorMessage}): _items = items,_banks = banks;
  

@override final  RefundStatus? statusFilter;
 final  List<RefundRequestRecord> _items;
@override@JsonKey() List<RefundRequestRecord> get items {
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

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isSubmitting;
@override final  String? infoMessage;
@override final  String? errorMessage;

/// Create a copy of MyRefundsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MyRefundsStateCopyWith<_MyRefundsState> get copyWith => __$MyRefundsStateCopyWithImpl<_MyRefundsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyRefundsState&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&const DeepCollectionEquality().equals(other._items, _items)&&const DeepCollectionEquality().equals(other._banks, _banks)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.infoMessage, infoMessage) || other.infoMessage == infoMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,statusFilter,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_banks),isLoading,isSubmitting,infoMessage,errorMessage);

@override
String toString() {
  return 'MyRefundsState(statusFilter: $statusFilter, items: $items, banks: $banks, isLoading: $isLoading, isSubmitting: $isSubmitting, infoMessage: $infoMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$MyRefundsStateCopyWith<$Res> implements $MyRefundsStateCopyWith<$Res> {
  factory _$MyRefundsStateCopyWith(_MyRefundsState value, $Res Function(_MyRefundsState) _then) = __$MyRefundsStateCopyWithImpl;
@override @useResult
$Res call({
 RefundStatus? statusFilter, List<RefundRequestRecord> items, List<BankOption> banks, bool isLoading, bool isSubmitting, String? infoMessage, String? errorMessage
});




}
/// @nodoc
class __$MyRefundsStateCopyWithImpl<$Res>
    implements _$MyRefundsStateCopyWith<$Res> {
  __$MyRefundsStateCopyWithImpl(this._self, this._then);

  final _MyRefundsState _self;
  final $Res Function(_MyRefundsState) _then;

/// Create a copy of MyRefundsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? statusFilter = freezed,Object? items = null,Object? banks = null,Object? isLoading = null,Object? isSubmitting = null,Object? infoMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_MyRefundsState(
statusFilter: freezed == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as RefundStatus?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<RefundRequestRecord>,banks: null == banks ? _self._banks : banks // ignore: cast_nullable_to_non_nullable
as List<BankOption>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,infoMessage: freezed == infoMessage ? _self.infoMessage : infoMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
