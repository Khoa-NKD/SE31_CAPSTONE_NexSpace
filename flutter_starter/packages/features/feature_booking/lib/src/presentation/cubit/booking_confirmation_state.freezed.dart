// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_confirmation_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookingConfirmationState {

 BookingRecord? get booking; CancellationPreview? get cancellationPreview; List<BankOption> get banks; bool get isLoading; bool get isCancelling; String? get infoMessage; String? get errorMessage;
/// Create a copy of BookingConfirmationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingConfirmationStateCopyWith<BookingConfirmationState> get copyWith => _$BookingConfirmationStateCopyWithImpl<BookingConfirmationState>(this as BookingConfirmationState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingConfirmationState&&(identical(other.booking, booking) || other.booking == booking)&&(identical(other.cancellationPreview, cancellationPreview) || other.cancellationPreview == cancellationPreview)&&const DeepCollectionEquality().equals(other.banks, banks)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isCancelling, isCancelling) || other.isCancelling == isCancelling)&&(identical(other.infoMessage, infoMessage) || other.infoMessage == infoMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,booking,cancellationPreview,const DeepCollectionEquality().hash(banks),isLoading,isCancelling,infoMessage,errorMessage);

@override
String toString() {
  return 'BookingConfirmationState(booking: $booking, cancellationPreview: $cancellationPreview, banks: $banks, isLoading: $isLoading, isCancelling: $isCancelling, infoMessage: $infoMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $BookingConfirmationStateCopyWith<$Res>  {
  factory $BookingConfirmationStateCopyWith(BookingConfirmationState value, $Res Function(BookingConfirmationState) _then) = _$BookingConfirmationStateCopyWithImpl;
@useResult
$Res call({
 BookingRecord? booking, CancellationPreview? cancellationPreview, List<BankOption> banks, bool isLoading, bool isCancelling, String? infoMessage, String? errorMessage
});


$BookingRecordCopyWith<$Res>? get booking;$CancellationPreviewCopyWith<$Res>? get cancellationPreview;

}
/// @nodoc
class _$BookingConfirmationStateCopyWithImpl<$Res>
    implements $BookingConfirmationStateCopyWith<$Res> {
  _$BookingConfirmationStateCopyWithImpl(this._self, this._then);

  final BookingConfirmationState _self;
  final $Res Function(BookingConfirmationState) _then;

/// Create a copy of BookingConfirmationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? booking = freezed,Object? cancellationPreview = freezed,Object? banks = null,Object? isLoading = null,Object? isCancelling = null,Object? infoMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
booking: freezed == booking ? _self.booking : booking // ignore: cast_nullable_to_non_nullable
as BookingRecord?,cancellationPreview: freezed == cancellationPreview ? _self.cancellationPreview : cancellationPreview // ignore: cast_nullable_to_non_nullable
as CancellationPreview?,banks: null == banks ? _self.banks : banks // ignore: cast_nullable_to_non_nullable
as List<BankOption>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isCancelling: null == isCancelling ? _self.isCancelling : isCancelling // ignore: cast_nullable_to_non_nullable
as bool,infoMessage: freezed == infoMessage ? _self.infoMessage : infoMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of BookingConfirmationState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingRecordCopyWith<$Res>? get booking {
    if (_self.booking == null) {
    return null;
  }

  return $BookingRecordCopyWith<$Res>(_self.booking!, (value) {
    return _then(_self.copyWith(booking: value));
  });
}/// Create a copy of BookingConfirmationState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CancellationPreviewCopyWith<$Res>? get cancellationPreview {
    if (_self.cancellationPreview == null) {
    return null;
  }

  return $CancellationPreviewCopyWith<$Res>(_self.cancellationPreview!, (value) {
    return _then(_self.copyWith(cancellationPreview: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookingConfirmationState].
extension BookingConfirmationStatePatterns on BookingConfirmationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingConfirmationState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingConfirmationState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingConfirmationState value)  $default,){
final _that = this;
switch (_that) {
case _BookingConfirmationState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingConfirmationState value)?  $default,){
final _that = this;
switch (_that) {
case _BookingConfirmationState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BookingRecord? booking,  CancellationPreview? cancellationPreview,  List<BankOption> banks,  bool isLoading,  bool isCancelling,  String? infoMessage,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingConfirmationState() when $default != null:
return $default(_that.booking,_that.cancellationPreview,_that.banks,_that.isLoading,_that.isCancelling,_that.infoMessage,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BookingRecord? booking,  CancellationPreview? cancellationPreview,  List<BankOption> banks,  bool isLoading,  bool isCancelling,  String? infoMessage,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _BookingConfirmationState():
return $default(_that.booking,_that.cancellationPreview,_that.banks,_that.isLoading,_that.isCancelling,_that.infoMessage,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BookingRecord? booking,  CancellationPreview? cancellationPreview,  List<BankOption> banks,  bool isLoading,  bool isCancelling,  String? infoMessage,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _BookingConfirmationState() when $default != null:
return $default(_that.booking,_that.cancellationPreview,_that.banks,_that.isLoading,_that.isCancelling,_that.infoMessage,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _BookingConfirmationState implements BookingConfirmationState {
  const _BookingConfirmationState({this.booking, this.cancellationPreview, final  List<BankOption> banks = const <BankOption>[], this.isLoading = false, this.isCancelling = false, this.infoMessage, this.errorMessage}): _banks = banks;
  

@override final  BookingRecord? booking;
@override final  CancellationPreview? cancellationPreview;
 final  List<BankOption> _banks;
@override@JsonKey() List<BankOption> get banks {
  if (_banks is EqualUnmodifiableListView) return _banks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_banks);
}

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isCancelling;
@override final  String? infoMessage;
@override final  String? errorMessage;

/// Create a copy of BookingConfirmationState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingConfirmationStateCopyWith<_BookingConfirmationState> get copyWith => __$BookingConfirmationStateCopyWithImpl<_BookingConfirmationState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingConfirmationState&&(identical(other.booking, booking) || other.booking == booking)&&(identical(other.cancellationPreview, cancellationPreview) || other.cancellationPreview == cancellationPreview)&&const DeepCollectionEquality().equals(other._banks, _banks)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isCancelling, isCancelling) || other.isCancelling == isCancelling)&&(identical(other.infoMessage, infoMessage) || other.infoMessage == infoMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,booking,cancellationPreview,const DeepCollectionEquality().hash(_banks),isLoading,isCancelling,infoMessage,errorMessage);

@override
String toString() {
  return 'BookingConfirmationState(booking: $booking, cancellationPreview: $cancellationPreview, banks: $banks, isLoading: $isLoading, isCancelling: $isCancelling, infoMessage: $infoMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$BookingConfirmationStateCopyWith<$Res> implements $BookingConfirmationStateCopyWith<$Res> {
  factory _$BookingConfirmationStateCopyWith(_BookingConfirmationState value, $Res Function(_BookingConfirmationState) _then) = __$BookingConfirmationStateCopyWithImpl;
@override @useResult
$Res call({
 BookingRecord? booking, CancellationPreview? cancellationPreview, List<BankOption> banks, bool isLoading, bool isCancelling, String? infoMessage, String? errorMessage
});


@override $BookingRecordCopyWith<$Res>? get booking;@override $CancellationPreviewCopyWith<$Res>? get cancellationPreview;

}
/// @nodoc
class __$BookingConfirmationStateCopyWithImpl<$Res>
    implements _$BookingConfirmationStateCopyWith<$Res> {
  __$BookingConfirmationStateCopyWithImpl(this._self, this._then);

  final _BookingConfirmationState _self;
  final $Res Function(_BookingConfirmationState) _then;

/// Create a copy of BookingConfirmationState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? booking = freezed,Object? cancellationPreview = freezed,Object? banks = null,Object? isLoading = null,Object? isCancelling = null,Object? infoMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_BookingConfirmationState(
booking: freezed == booking ? _self.booking : booking // ignore: cast_nullable_to_non_nullable
as BookingRecord?,cancellationPreview: freezed == cancellationPreview ? _self.cancellationPreview : cancellationPreview // ignore: cast_nullable_to_non_nullable
as CancellationPreview?,banks: null == banks ? _self._banks : banks // ignore: cast_nullable_to_non_nullable
as List<BankOption>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isCancelling: null == isCancelling ? _self.isCancelling : isCancelling // ignore: cast_nullable_to_non_nullable
as bool,infoMessage: freezed == infoMessage ? _self.infoMessage : infoMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of BookingConfirmationState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingRecordCopyWith<$Res>? get booking {
    if (_self.booking == null) {
    return null;
  }

  return $BookingRecordCopyWith<$Res>(_self.booking!, (value) {
    return _then(_self.copyWith(booking: value));
  });
}/// Create a copy of BookingConfirmationState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CancellationPreviewCopyWith<$Res>? get cancellationPreview {
    if (_self.cancellationPreview == null) {
    return null;
  }

  return $CancellationPreviewCopyWith<$Res>(_self.cancellationPreview!, (value) {
    return _then(_self.copyWith(cancellationPreview: value));
  });
}
}

// dart format on
