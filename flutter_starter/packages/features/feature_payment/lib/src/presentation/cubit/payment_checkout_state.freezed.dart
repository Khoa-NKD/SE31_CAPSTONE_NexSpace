// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_checkout_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaymentCheckoutState {

 int get bookingId; String? get bookingCode; String? get seatCode; PaymentCheckout? get checkout; PaymentStatusSnapshot? get statusSnapshot; ExchangeRateQuote? get exchangeRate; bool get isLoading; bool get isCancelling; bool get isDownloadingInvoice; bool get isCancelledByUser; bool get isExpired; int get remainingSeconds; String? get savedInvoicePath; String? get infoMessage; String? get errorMessage;
/// Create a copy of PaymentCheckoutState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentCheckoutStateCopyWith<PaymentCheckoutState> get copyWith => _$PaymentCheckoutStateCopyWithImpl<PaymentCheckoutState>(this as PaymentCheckoutState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentCheckoutState&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.bookingCode, bookingCode) || other.bookingCode == bookingCode)&&(identical(other.seatCode, seatCode) || other.seatCode == seatCode)&&(identical(other.checkout, checkout) || other.checkout == checkout)&&(identical(other.statusSnapshot, statusSnapshot) || other.statusSnapshot == statusSnapshot)&&(identical(other.exchangeRate, exchangeRate) || other.exchangeRate == exchangeRate)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isCancelling, isCancelling) || other.isCancelling == isCancelling)&&(identical(other.isDownloadingInvoice, isDownloadingInvoice) || other.isDownloadingInvoice == isDownloadingInvoice)&&(identical(other.isCancelledByUser, isCancelledByUser) || other.isCancelledByUser == isCancelledByUser)&&(identical(other.isExpired, isExpired) || other.isExpired == isExpired)&&(identical(other.remainingSeconds, remainingSeconds) || other.remainingSeconds == remainingSeconds)&&(identical(other.savedInvoicePath, savedInvoicePath) || other.savedInvoicePath == savedInvoicePath)&&(identical(other.infoMessage, infoMessage) || other.infoMessage == infoMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,bookingId,bookingCode,seatCode,checkout,statusSnapshot,exchangeRate,isLoading,isCancelling,isDownloadingInvoice,isCancelledByUser,isExpired,remainingSeconds,savedInvoicePath,infoMessage,errorMessage);

@override
String toString() {
  return 'PaymentCheckoutState(bookingId: $bookingId, bookingCode: $bookingCode, seatCode: $seatCode, checkout: $checkout, statusSnapshot: $statusSnapshot, exchangeRate: $exchangeRate, isLoading: $isLoading, isCancelling: $isCancelling, isDownloadingInvoice: $isDownloadingInvoice, isCancelledByUser: $isCancelledByUser, isExpired: $isExpired, remainingSeconds: $remainingSeconds, savedInvoicePath: $savedInvoicePath, infoMessage: $infoMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $PaymentCheckoutStateCopyWith<$Res>  {
  factory $PaymentCheckoutStateCopyWith(PaymentCheckoutState value, $Res Function(PaymentCheckoutState) _then) = _$PaymentCheckoutStateCopyWithImpl;
@useResult
$Res call({
 int bookingId, String? bookingCode, String? seatCode, PaymentCheckout? checkout, PaymentStatusSnapshot? statusSnapshot, ExchangeRateQuote? exchangeRate, bool isLoading, bool isCancelling, bool isDownloadingInvoice, bool isCancelledByUser, bool isExpired, int remainingSeconds, String? savedInvoicePath, String? infoMessage, String? errorMessage
});




}
/// @nodoc
class _$PaymentCheckoutStateCopyWithImpl<$Res>
    implements $PaymentCheckoutStateCopyWith<$Res> {
  _$PaymentCheckoutStateCopyWithImpl(this._self, this._then);

  final PaymentCheckoutState _self;
  final $Res Function(PaymentCheckoutState) _then;

/// Create a copy of PaymentCheckoutState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookingId = null,Object? bookingCode = freezed,Object? seatCode = freezed,Object? checkout = freezed,Object? statusSnapshot = freezed,Object? exchangeRate = freezed,Object? isLoading = null,Object? isCancelling = null,Object? isDownloadingInvoice = null,Object? isCancelledByUser = null,Object? isExpired = null,Object? remainingSeconds = null,Object? savedInvoicePath = freezed,Object? infoMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,bookingCode: freezed == bookingCode ? _self.bookingCode : bookingCode // ignore: cast_nullable_to_non_nullable
as String?,seatCode: freezed == seatCode ? _self.seatCode : seatCode // ignore: cast_nullable_to_non_nullable
as String?,checkout: freezed == checkout ? _self.checkout : checkout // ignore: cast_nullable_to_non_nullable
as PaymentCheckout?,statusSnapshot: freezed == statusSnapshot ? _self.statusSnapshot : statusSnapshot // ignore: cast_nullable_to_non_nullable
as PaymentStatusSnapshot?,exchangeRate: freezed == exchangeRate ? _self.exchangeRate : exchangeRate // ignore: cast_nullable_to_non_nullable
as ExchangeRateQuote?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isCancelling: null == isCancelling ? _self.isCancelling : isCancelling // ignore: cast_nullable_to_non_nullable
as bool,isDownloadingInvoice: null == isDownloadingInvoice ? _self.isDownloadingInvoice : isDownloadingInvoice // ignore: cast_nullable_to_non_nullable
as bool,isCancelledByUser: null == isCancelledByUser ? _self.isCancelledByUser : isCancelledByUser // ignore: cast_nullable_to_non_nullable
as bool,isExpired: null == isExpired ? _self.isExpired : isExpired // ignore: cast_nullable_to_non_nullable
as bool,remainingSeconds: null == remainingSeconds ? _self.remainingSeconds : remainingSeconds // ignore: cast_nullable_to_non_nullable
as int,savedInvoicePath: freezed == savedInvoicePath ? _self.savedInvoicePath : savedInvoicePath // ignore: cast_nullable_to_non_nullable
as String?,infoMessage: freezed == infoMessage ? _self.infoMessage : infoMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentCheckoutState].
extension PaymentCheckoutStatePatterns on PaymentCheckoutState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentCheckoutState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentCheckoutState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentCheckoutState value)  $default,){
final _that = this;
switch (_that) {
case _PaymentCheckoutState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentCheckoutState value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentCheckoutState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int bookingId,  String? bookingCode,  String? seatCode,  PaymentCheckout? checkout,  PaymentStatusSnapshot? statusSnapshot,  ExchangeRateQuote? exchangeRate,  bool isLoading,  bool isCancelling,  bool isDownloadingInvoice,  bool isCancelledByUser,  bool isExpired,  int remainingSeconds,  String? savedInvoicePath,  String? infoMessage,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentCheckoutState() when $default != null:
return $default(_that.bookingId,_that.bookingCode,_that.seatCode,_that.checkout,_that.statusSnapshot,_that.exchangeRate,_that.isLoading,_that.isCancelling,_that.isDownloadingInvoice,_that.isCancelledByUser,_that.isExpired,_that.remainingSeconds,_that.savedInvoicePath,_that.infoMessage,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int bookingId,  String? bookingCode,  String? seatCode,  PaymentCheckout? checkout,  PaymentStatusSnapshot? statusSnapshot,  ExchangeRateQuote? exchangeRate,  bool isLoading,  bool isCancelling,  bool isDownloadingInvoice,  bool isCancelledByUser,  bool isExpired,  int remainingSeconds,  String? savedInvoicePath,  String? infoMessage,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _PaymentCheckoutState():
return $default(_that.bookingId,_that.bookingCode,_that.seatCode,_that.checkout,_that.statusSnapshot,_that.exchangeRate,_that.isLoading,_that.isCancelling,_that.isDownloadingInvoice,_that.isCancelledByUser,_that.isExpired,_that.remainingSeconds,_that.savedInvoicePath,_that.infoMessage,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int bookingId,  String? bookingCode,  String? seatCode,  PaymentCheckout? checkout,  PaymentStatusSnapshot? statusSnapshot,  ExchangeRateQuote? exchangeRate,  bool isLoading,  bool isCancelling,  bool isDownloadingInvoice,  bool isCancelledByUser,  bool isExpired,  int remainingSeconds,  String? savedInvoicePath,  String? infoMessage,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _PaymentCheckoutState() when $default != null:
return $default(_that.bookingId,_that.bookingCode,_that.seatCode,_that.checkout,_that.statusSnapshot,_that.exchangeRate,_that.isLoading,_that.isCancelling,_that.isDownloadingInvoice,_that.isCancelledByUser,_that.isExpired,_that.remainingSeconds,_that.savedInvoicePath,_that.infoMessage,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _PaymentCheckoutState extends PaymentCheckoutState {
  const _PaymentCheckoutState({required this.bookingId, this.bookingCode, this.seatCode, this.checkout, this.statusSnapshot, this.exchangeRate, this.isLoading = true, this.isCancelling = false, this.isDownloadingInvoice = false, this.isCancelledByUser = false, this.isExpired = false, this.remainingSeconds = 600, this.savedInvoicePath, this.infoMessage, this.errorMessage}): super._();
  

@override final  int bookingId;
@override final  String? bookingCode;
@override final  String? seatCode;
@override final  PaymentCheckout? checkout;
@override final  PaymentStatusSnapshot? statusSnapshot;
@override final  ExchangeRateQuote? exchangeRate;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isCancelling;
@override@JsonKey() final  bool isDownloadingInvoice;
@override@JsonKey() final  bool isCancelledByUser;
@override@JsonKey() final  bool isExpired;
@override@JsonKey() final  int remainingSeconds;
@override final  String? savedInvoicePath;
@override final  String? infoMessage;
@override final  String? errorMessage;

/// Create a copy of PaymentCheckoutState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentCheckoutStateCopyWith<_PaymentCheckoutState> get copyWith => __$PaymentCheckoutStateCopyWithImpl<_PaymentCheckoutState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentCheckoutState&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.bookingCode, bookingCode) || other.bookingCode == bookingCode)&&(identical(other.seatCode, seatCode) || other.seatCode == seatCode)&&(identical(other.checkout, checkout) || other.checkout == checkout)&&(identical(other.statusSnapshot, statusSnapshot) || other.statusSnapshot == statusSnapshot)&&(identical(other.exchangeRate, exchangeRate) || other.exchangeRate == exchangeRate)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isCancelling, isCancelling) || other.isCancelling == isCancelling)&&(identical(other.isDownloadingInvoice, isDownloadingInvoice) || other.isDownloadingInvoice == isDownloadingInvoice)&&(identical(other.isCancelledByUser, isCancelledByUser) || other.isCancelledByUser == isCancelledByUser)&&(identical(other.isExpired, isExpired) || other.isExpired == isExpired)&&(identical(other.remainingSeconds, remainingSeconds) || other.remainingSeconds == remainingSeconds)&&(identical(other.savedInvoicePath, savedInvoicePath) || other.savedInvoicePath == savedInvoicePath)&&(identical(other.infoMessage, infoMessage) || other.infoMessage == infoMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,bookingId,bookingCode,seatCode,checkout,statusSnapshot,exchangeRate,isLoading,isCancelling,isDownloadingInvoice,isCancelledByUser,isExpired,remainingSeconds,savedInvoicePath,infoMessage,errorMessage);

@override
String toString() {
  return 'PaymentCheckoutState(bookingId: $bookingId, bookingCode: $bookingCode, seatCode: $seatCode, checkout: $checkout, statusSnapshot: $statusSnapshot, exchangeRate: $exchangeRate, isLoading: $isLoading, isCancelling: $isCancelling, isDownloadingInvoice: $isDownloadingInvoice, isCancelledByUser: $isCancelledByUser, isExpired: $isExpired, remainingSeconds: $remainingSeconds, savedInvoicePath: $savedInvoicePath, infoMessage: $infoMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$PaymentCheckoutStateCopyWith<$Res> implements $PaymentCheckoutStateCopyWith<$Res> {
  factory _$PaymentCheckoutStateCopyWith(_PaymentCheckoutState value, $Res Function(_PaymentCheckoutState) _then) = __$PaymentCheckoutStateCopyWithImpl;
@override @useResult
$Res call({
 int bookingId, String? bookingCode, String? seatCode, PaymentCheckout? checkout, PaymentStatusSnapshot? statusSnapshot, ExchangeRateQuote? exchangeRate, bool isLoading, bool isCancelling, bool isDownloadingInvoice, bool isCancelledByUser, bool isExpired, int remainingSeconds, String? savedInvoicePath, String? infoMessage, String? errorMessage
});




}
/// @nodoc
class __$PaymentCheckoutStateCopyWithImpl<$Res>
    implements _$PaymentCheckoutStateCopyWith<$Res> {
  __$PaymentCheckoutStateCopyWithImpl(this._self, this._then);

  final _PaymentCheckoutState _self;
  final $Res Function(_PaymentCheckoutState) _then;

/// Create a copy of PaymentCheckoutState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? bookingCode = freezed,Object? seatCode = freezed,Object? checkout = freezed,Object? statusSnapshot = freezed,Object? exchangeRate = freezed,Object? isLoading = null,Object? isCancelling = null,Object? isDownloadingInvoice = null,Object? isCancelledByUser = null,Object? isExpired = null,Object? remainingSeconds = null,Object? savedInvoicePath = freezed,Object? infoMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_PaymentCheckoutState(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,bookingCode: freezed == bookingCode ? _self.bookingCode : bookingCode // ignore: cast_nullable_to_non_nullable
as String?,seatCode: freezed == seatCode ? _self.seatCode : seatCode // ignore: cast_nullable_to_non_nullable
as String?,checkout: freezed == checkout ? _self.checkout : checkout // ignore: cast_nullable_to_non_nullable
as PaymentCheckout?,statusSnapshot: freezed == statusSnapshot ? _self.statusSnapshot : statusSnapshot // ignore: cast_nullable_to_non_nullable
as PaymentStatusSnapshot?,exchangeRate: freezed == exchangeRate ? _self.exchangeRate : exchangeRate // ignore: cast_nullable_to_non_nullable
as ExchangeRateQuote?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isCancelling: null == isCancelling ? _self.isCancelling : isCancelling // ignore: cast_nullable_to_non_nullable
as bool,isDownloadingInvoice: null == isDownloadingInvoice ? _self.isDownloadingInvoice : isDownloadingInvoice // ignore: cast_nullable_to_non_nullable
as bool,isCancelledByUser: null == isCancelledByUser ? _self.isCancelledByUser : isCancelledByUser // ignore: cast_nullable_to_non_nullable
as bool,isExpired: null == isExpired ? _self.isExpired : isExpired // ignore: cast_nullable_to_non_nullable
as bool,remainingSeconds: null == remainingSeconds ? _self.remainingSeconds : remainingSeconds // ignore: cast_nullable_to_non_nullable
as int,savedInvoicePath: freezed == savedInvoicePath ? _self.savedInvoicePath : savedInvoicePath // ignore: cast_nullable_to_non_nullable
as String?,infoMessage: freezed == infoMessage ? _self.infoMessage : infoMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
