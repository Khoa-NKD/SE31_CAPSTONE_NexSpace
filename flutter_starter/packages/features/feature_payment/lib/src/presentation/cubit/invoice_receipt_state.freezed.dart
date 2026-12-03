// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_receipt_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InvoiceReceiptState {

 int get bookingId; InvoiceDetail? get invoice; bool get isLoading; bool get isDownloading; String? get savedFilePath; String? get infoMessage; String? get errorMessage;
/// Create a copy of InvoiceReceiptState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvoiceReceiptStateCopyWith<InvoiceReceiptState> get copyWith => _$InvoiceReceiptStateCopyWithImpl<InvoiceReceiptState>(this as InvoiceReceiptState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvoiceReceiptState&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.invoice, invoice) || other.invoice == invoice)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isDownloading, isDownloading) || other.isDownloading == isDownloading)&&(identical(other.savedFilePath, savedFilePath) || other.savedFilePath == savedFilePath)&&(identical(other.infoMessage, infoMessage) || other.infoMessage == infoMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,bookingId,invoice,isLoading,isDownloading,savedFilePath,infoMessage,errorMessage);

@override
String toString() {
  return 'InvoiceReceiptState(bookingId: $bookingId, invoice: $invoice, isLoading: $isLoading, isDownloading: $isDownloading, savedFilePath: $savedFilePath, infoMessage: $infoMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $InvoiceReceiptStateCopyWith<$Res>  {
  factory $InvoiceReceiptStateCopyWith(InvoiceReceiptState value, $Res Function(InvoiceReceiptState) _then) = _$InvoiceReceiptStateCopyWithImpl;
@useResult
$Res call({
 int bookingId, InvoiceDetail? invoice, bool isLoading, bool isDownloading, String? savedFilePath, String? infoMessage, String? errorMessage
});




}
/// @nodoc
class _$InvoiceReceiptStateCopyWithImpl<$Res>
    implements $InvoiceReceiptStateCopyWith<$Res> {
  _$InvoiceReceiptStateCopyWithImpl(this._self, this._then);

  final InvoiceReceiptState _self;
  final $Res Function(InvoiceReceiptState) _then;

/// Create a copy of InvoiceReceiptState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bookingId = null,Object? invoice = freezed,Object? isLoading = null,Object? isDownloading = null,Object? savedFilePath = freezed,Object? infoMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,invoice: freezed == invoice ? _self.invoice : invoice // ignore: cast_nullable_to_non_nullable
as InvoiceDetail?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isDownloading: null == isDownloading ? _self.isDownloading : isDownloading // ignore: cast_nullable_to_non_nullable
as bool,savedFilePath: freezed == savedFilePath ? _self.savedFilePath : savedFilePath // ignore: cast_nullable_to_non_nullable
as String?,infoMessage: freezed == infoMessage ? _self.infoMessage : infoMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InvoiceReceiptState].
extension InvoiceReceiptStatePatterns on InvoiceReceiptState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InvoiceReceiptState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InvoiceReceiptState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InvoiceReceiptState value)  $default,){
final _that = this;
switch (_that) {
case _InvoiceReceiptState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InvoiceReceiptState value)?  $default,){
final _that = this;
switch (_that) {
case _InvoiceReceiptState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int bookingId,  InvoiceDetail? invoice,  bool isLoading,  bool isDownloading,  String? savedFilePath,  String? infoMessage,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InvoiceReceiptState() when $default != null:
return $default(_that.bookingId,_that.invoice,_that.isLoading,_that.isDownloading,_that.savedFilePath,_that.infoMessage,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int bookingId,  InvoiceDetail? invoice,  bool isLoading,  bool isDownloading,  String? savedFilePath,  String? infoMessage,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _InvoiceReceiptState():
return $default(_that.bookingId,_that.invoice,_that.isLoading,_that.isDownloading,_that.savedFilePath,_that.infoMessage,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int bookingId,  InvoiceDetail? invoice,  bool isLoading,  bool isDownloading,  String? savedFilePath,  String? infoMessage,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _InvoiceReceiptState() when $default != null:
return $default(_that.bookingId,_that.invoice,_that.isLoading,_that.isDownloading,_that.savedFilePath,_that.infoMessage,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _InvoiceReceiptState implements InvoiceReceiptState {
  const _InvoiceReceiptState({required this.bookingId, this.invoice, this.isLoading = true, this.isDownloading = false, this.savedFilePath, this.infoMessage, this.errorMessage});
  

@override final  int bookingId;
@override final  InvoiceDetail? invoice;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isDownloading;
@override final  String? savedFilePath;
@override final  String? infoMessage;
@override final  String? errorMessage;

/// Create a copy of InvoiceReceiptState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InvoiceReceiptStateCopyWith<_InvoiceReceiptState> get copyWith => __$InvoiceReceiptStateCopyWithImpl<_InvoiceReceiptState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InvoiceReceiptState&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.invoice, invoice) || other.invoice == invoice)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isDownloading, isDownloading) || other.isDownloading == isDownloading)&&(identical(other.savedFilePath, savedFilePath) || other.savedFilePath == savedFilePath)&&(identical(other.infoMessage, infoMessage) || other.infoMessage == infoMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,bookingId,invoice,isLoading,isDownloading,savedFilePath,infoMessage,errorMessage);

@override
String toString() {
  return 'InvoiceReceiptState(bookingId: $bookingId, invoice: $invoice, isLoading: $isLoading, isDownloading: $isDownloading, savedFilePath: $savedFilePath, infoMessage: $infoMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$InvoiceReceiptStateCopyWith<$Res> implements $InvoiceReceiptStateCopyWith<$Res> {
  factory _$InvoiceReceiptStateCopyWith(_InvoiceReceiptState value, $Res Function(_InvoiceReceiptState) _then) = __$InvoiceReceiptStateCopyWithImpl;
@override @useResult
$Res call({
 int bookingId, InvoiceDetail? invoice, bool isLoading, bool isDownloading, String? savedFilePath, String? infoMessage, String? errorMessage
});




}
/// @nodoc
class __$InvoiceReceiptStateCopyWithImpl<$Res>
    implements _$InvoiceReceiptStateCopyWith<$Res> {
  __$InvoiceReceiptStateCopyWithImpl(this._self, this._then);

  final _InvoiceReceiptState _self;
  final $Res Function(_InvoiceReceiptState) _then;

/// Create a copy of InvoiceReceiptState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bookingId = null,Object? invoice = freezed,Object? isLoading = null,Object? isDownloading = null,Object? savedFilePath = freezed,Object? infoMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_InvoiceReceiptState(
bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,invoice: freezed == invoice ? _self.invoice : invoice // ignore: cast_nullable_to_non_nullable
as InvoiceDetail?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isDownloading: null == isDownloading ? _self.isDownloading : isDownloading // ignore: cast_nullable_to_non_nullable
as bool,savedFilePath: freezed == savedFilePath ? _self.savedFilePath : savedFilePath // ignore: cast_nullable_to_non_nullable
as String?,infoMessage: freezed == infoMessage ? _self.infoMessage : infoMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
