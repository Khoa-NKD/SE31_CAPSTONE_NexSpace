// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'refund.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BankOption {

 String get name; String? get code; String get bin; String? get shortName;
/// Create a copy of BankOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BankOptionCopyWith<BankOption> get copyWith => _$BankOptionCopyWithImpl<BankOption>(this as BankOption, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BankOption&&(identical(other.name, name) || other.name == name)&&(identical(other.code, code) || other.code == code)&&(identical(other.bin, bin) || other.bin == bin)&&(identical(other.shortName, shortName) || other.shortName == shortName));
}


@override
int get hashCode => Object.hash(runtimeType,name,code,bin,shortName);

@override
String toString() {
  return 'BankOption(name: $name, code: $code, bin: $bin, shortName: $shortName)';
}


}

/// @nodoc
abstract mixin class $BankOptionCopyWith<$Res>  {
  factory $BankOptionCopyWith(BankOption value, $Res Function(BankOption) _then) = _$BankOptionCopyWithImpl;
@useResult
$Res call({
 String name, String? code, String bin, String? shortName
});




}
/// @nodoc
class _$BankOptionCopyWithImpl<$Res>
    implements $BankOptionCopyWith<$Res> {
  _$BankOptionCopyWithImpl(this._self, this._then);

  final BankOption _self;
  final $Res Function(BankOption) _then;

/// Create a copy of BankOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? code = freezed,Object? bin = null,Object? shortName = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,bin: null == bin ? _self.bin : bin // ignore: cast_nullable_to_non_nullable
as String,shortName: freezed == shortName ? _self.shortName : shortName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BankOption].
extension BankOptionPatterns on BankOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BankOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BankOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BankOption value)  $default,){
final _that = this;
switch (_that) {
case _BankOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BankOption value)?  $default,){
final _that = this;
switch (_that) {
case _BankOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? code,  String bin,  String? shortName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BankOption() when $default != null:
return $default(_that.name,_that.code,_that.bin,_that.shortName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? code,  String bin,  String? shortName)  $default,) {final _that = this;
switch (_that) {
case _BankOption():
return $default(_that.name,_that.code,_that.bin,_that.shortName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? code,  String bin,  String? shortName)?  $default,) {final _that = this;
switch (_that) {
case _BankOption() when $default != null:
return $default(_that.name,_that.code,_that.bin,_that.shortName);case _:
  return null;

}
}

}

/// @nodoc


class _BankOption implements BankOption {
  const _BankOption({required this.name, this.code, required this.bin, this.shortName});
  

@override final  String name;
@override final  String? code;
@override final  String bin;
@override final  String? shortName;

/// Create a copy of BankOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BankOptionCopyWith<_BankOption> get copyWith => __$BankOptionCopyWithImpl<_BankOption>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BankOption&&(identical(other.name, name) || other.name == name)&&(identical(other.code, code) || other.code == code)&&(identical(other.bin, bin) || other.bin == bin)&&(identical(other.shortName, shortName) || other.shortName == shortName));
}


@override
int get hashCode => Object.hash(runtimeType,name,code,bin,shortName);

@override
String toString() {
  return 'BankOption(name: $name, code: $code, bin: $bin, shortName: $shortName)';
}


}

/// @nodoc
abstract mixin class _$BankOptionCopyWith<$Res> implements $BankOptionCopyWith<$Res> {
  factory _$BankOptionCopyWith(_BankOption value, $Res Function(_BankOption) _then) = __$BankOptionCopyWithImpl;
@override @useResult
$Res call({
 String name, String? code, String bin, String? shortName
});




}
/// @nodoc
class __$BankOptionCopyWithImpl<$Res>
    implements _$BankOptionCopyWith<$Res> {
  __$BankOptionCopyWithImpl(this._self, this._then);

  final _BankOption _self;
  final $Res Function(_BankOption) _then;

/// Create a copy of BankOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? code = freezed,Object? bin = null,Object? shortName = freezed,}) {
  return _then(_BankOption(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,bin: null == bin ? _self.bin : bin // ignore: cast_nullable_to_non_nullable
as String,shortName: freezed == shortName ? _self.shortName : shortName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$RefundRequestRecord {

 int get id; int get bookingId; String get bookingCode; BookingStatus? get bookingStatus; String? get bookingStartTime; String? get bookingEndTime; String? get workspaceName; String? get workspaceAddress; String? get seatCode; String? get resourceName; double get originalPaidAmount; double get requestedAmount; double? get approvedAmount; RefundStatus get status; String? get sourceLabel; String? get reason; String? get bankName; String? get bankBin; String? get bankAccountNumber; String? get bankAccountName; bool get needsBankInfo; bool get autoRefundSupportedBank; String? get adminNote; String? get refundReference; String? get createdAt;
/// Create a copy of RefundRequestRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RefundRequestRecordCopyWith<RefundRequestRecord> get copyWith => _$RefundRequestRecordCopyWithImpl<RefundRequestRecord>(this as RefundRequestRecord, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RefundRequestRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.bookingCode, bookingCode) || other.bookingCode == bookingCode)&&(identical(other.bookingStatus, bookingStatus) || other.bookingStatus == bookingStatus)&&(identical(other.bookingStartTime, bookingStartTime) || other.bookingStartTime == bookingStartTime)&&(identical(other.bookingEndTime, bookingEndTime) || other.bookingEndTime == bookingEndTime)&&(identical(other.workspaceName, workspaceName) || other.workspaceName == workspaceName)&&(identical(other.workspaceAddress, workspaceAddress) || other.workspaceAddress == workspaceAddress)&&(identical(other.seatCode, seatCode) || other.seatCode == seatCode)&&(identical(other.resourceName, resourceName) || other.resourceName == resourceName)&&(identical(other.originalPaidAmount, originalPaidAmount) || other.originalPaidAmount == originalPaidAmount)&&(identical(other.requestedAmount, requestedAmount) || other.requestedAmount == requestedAmount)&&(identical(other.approvedAmount, approvedAmount) || other.approvedAmount == approvedAmount)&&(identical(other.status, status) || other.status == status)&&(identical(other.sourceLabel, sourceLabel) || other.sourceLabel == sourceLabel)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.bankBin, bankBin) || other.bankBin == bankBin)&&(identical(other.bankAccountNumber, bankAccountNumber) || other.bankAccountNumber == bankAccountNumber)&&(identical(other.bankAccountName, bankAccountName) || other.bankAccountName == bankAccountName)&&(identical(other.needsBankInfo, needsBankInfo) || other.needsBankInfo == needsBankInfo)&&(identical(other.autoRefundSupportedBank, autoRefundSupportedBank) || other.autoRefundSupportedBank == autoRefundSupportedBank)&&(identical(other.adminNote, adminNote) || other.adminNote == adminNote)&&(identical(other.refundReference, refundReference) || other.refundReference == refundReference)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,bookingId,bookingCode,bookingStatus,bookingStartTime,bookingEndTime,workspaceName,workspaceAddress,seatCode,resourceName,originalPaidAmount,requestedAmount,approvedAmount,status,sourceLabel,reason,bankName,bankBin,bankAccountNumber,bankAccountName,needsBankInfo,autoRefundSupportedBank,adminNote,refundReference,createdAt]);

@override
String toString() {
  return 'RefundRequestRecord(id: $id, bookingId: $bookingId, bookingCode: $bookingCode, bookingStatus: $bookingStatus, bookingStartTime: $bookingStartTime, bookingEndTime: $bookingEndTime, workspaceName: $workspaceName, workspaceAddress: $workspaceAddress, seatCode: $seatCode, resourceName: $resourceName, originalPaidAmount: $originalPaidAmount, requestedAmount: $requestedAmount, approvedAmount: $approvedAmount, status: $status, sourceLabel: $sourceLabel, reason: $reason, bankName: $bankName, bankBin: $bankBin, bankAccountNumber: $bankAccountNumber, bankAccountName: $bankAccountName, needsBankInfo: $needsBankInfo, autoRefundSupportedBank: $autoRefundSupportedBank, adminNote: $adminNote, refundReference: $refundReference, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $RefundRequestRecordCopyWith<$Res>  {
  factory $RefundRequestRecordCopyWith(RefundRequestRecord value, $Res Function(RefundRequestRecord) _then) = _$RefundRequestRecordCopyWithImpl;
@useResult
$Res call({
 int id, int bookingId, String bookingCode, BookingStatus? bookingStatus, String? bookingStartTime, String? bookingEndTime, String? workspaceName, String? workspaceAddress, String? seatCode, String? resourceName, double originalPaidAmount, double requestedAmount, double? approvedAmount, RefundStatus status, String? sourceLabel, String? reason, String? bankName, String? bankBin, String? bankAccountNumber, String? bankAccountName, bool needsBankInfo, bool autoRefundSupportedBank, String? adminNote, String? refundReference, String? createdAt
});




}
/// @nodoc
class _$RefundRequestRecordCopyWithImpl<$Res>
    implements $RefundRequestRecordCopyWith<$Res> {
  _$RefundRequestRecordCopyWithImpl(this._self, this._then);

  final RefundRequestRecord _self;
  final $Res Function(RefundRequestRecord) _then;

/// Create a copy of RefundRequestRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? bookingId = null,Object? bookingCode = null,Object? bookingStatus = freezed,Object? bookingStartTime = freezed,Object? bookingEndTime = freezed,Object? workspaceName = freezed,Object? workspaceAddress = freezed,Object? seatCode = freezed,Object? resourceName = freezed,Object? originalPaidAmount = null,Object? requestedAmount = null,Object? approvedAmount = freezed,Object? status = null,Object? sourceLabel = freezed,Object? reason = freezed,Object? bankName = freezed,Object? bankBin = freezed,Object? bankAccountNumber = freezed,Object? bankAccountName = freezed,Object? needsBankInfo = null,Object? autoRefundSupportedBank = null,Object? adminNote = freezed,Object? refundReference = freezed,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,bookingCode: null == bookingCode ? _self.bookingCode : bookingCode // ignore: cast_nullable_to_non_nullable
as String,bookingStatus: freezed == bookingStatus ? _self.bookingStatus : bookingStatus // ignore: cast_nullable_to_non_nullable
as BookingStatus?,bookingStartTime: freezed == bookingStartTime ? _self.bookingStartTime : bookingStartTime // ignore: cast_nullable_to_non_nullable
as String?,bookingEndTime: freezed == bookingEndTime ? _self.bookingEndTime : bookingEndTime // ignore: cast_nullable_to_non_nullable
as String?,workspaceName: freezed == workspaceName ? _self.workspaceName : workspaceName // ignore: cast_nullable_to_non_nullable
as String?,workspaceAddress: freezed == workspaceAddress ? _self.workspaceAddress : workspaceAddress // ignore: cast_nullable_to_non_nullable
as String?,seatCode: freezed == seatCode ? _self.seatCode : seatCode // ignore: cast_nullable_to_non_nullable
as String?,resourceName: freezed == resourceName ? _self.resourceName : resourceName // ignore: cast_nullable_to_non_nullable
as String?,originalPaidAmount: null == originalPaidAmount ? _self.originalPaidAmount : originalPaidAmount // ignore: cast_nullable_to_non_nullable
as double,requestedAmount: null == requestedAmount ? _self.requestedAmount : requestedAmount // ignore: cast_nullable_to_non_nullable
as double,approvedAmount: freezed == approvedAmount ? _self.approvedAmount : approvedAmount // ignore: cast_nullable_to_non_nullable
as double?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RefundStatus,sourceLabel: freezed == sourceLabel ? _self.sourceLabel : sourceLabel // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,bankBin: freezed == bankBin ? _self.bankBin : bankBin // ignore: cast_nullable_to_non_nullable
as String?,bankAccountNumber: freezed == bankAccountNumber ? _self.bankAccountNumber : bankAccountNumber // ignore: cast_nullable_to_non_nullable
as String?,bankAccountName: freezed == bankAccountName ? _self.bankAccountName : bankAccountName // ignore: cast_nullable_to_non_nullable
as String?,needsBankInfo: null == needsBankInfo ? _self.needsBankInfo : needsBankInfo // ignore: cast_nullable_to_non_nullable
as bool,autoRefundSupportedBank: null == autoRefundSupportedBank ? _self.autoRefundSupportedBank : autoRefundSupportedBank // ignore: cast_nullable_to_non_nullable
as bool,adminNote: freezed == adminNote ? _self.adminNote : adminNote // ignore: cast_nullable_to_non_nullable
as String?,refundReference: freezed == refundReference ? _self.refundReference : refundReference // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RefundRequestRecord].
extension RefundRequestRecordPatterns on RefundRequestRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RefundRequestRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RefundRequestRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RefundRequestRecord value)  $default,){
final _that = this;
switch (_that) {
case _RefundRequestRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RefundRequestRecord value)?  $default,){
final _that = this;
switch (_that) {
case _RefundRequestRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int bookingId,  String bookingCode,  BookingStatus? bookingStatus,  String? bookingStartTime,  String? bookingEndTime,  String? workspaceName,  String? workspaceAddress,  String? seatCode,  String? resourceName,  double originalPaidAmount,  double requestedAmount,  double? approvedAmount,  RefundStatus status,  String? sourceLabel,  String? reason,  String? bankName,  String? bankBin,  String? bankAccountNumber,  String? bankAccountName,  bool needsBankInfo,  bool autoRefundSupportedBank,  String? adminNote,  String? refundReference,  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RefundRequestRecord() when $default != null:
return $default(_that.id,_that.bookingId,_that.bookingCode,_that.bookingStatus,_that.bookingStartTime,_that.bookingEndTime,_that.workspaceName,_that.workspaceAddress,_that.seatCode,_that.resourceName,_that.originalPaidAmount,_that.requestedAmount,_that.approvedAmount,_that.status,_that.sourceLabel,_that.reason,_that.bankName,_that.bankBin,_that.bankAccountNumber,_that.bankAccountName,_that.needsBankInfo,_that.autoRefundSupportedBank,_that.adminNote,_that.refundReference,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int bookingId,  String bookingCode,  BookingStatus? bookingStatus,  String? bookingStartTime,  String? bookingEndTime,  String? workspaceName,  String? workspaceAddress,  String? seatCode,  String? resourceName,  double originalPaidAmount,  double requestedAmount,  double? approvedAmount,  RefundStatus status,  String? sourceLabel,  String? reason,  String? bankName,  String? bankBin,  String? bankAccountNumber,  String? bankAccountName,  bool needsBankInfo,  bool autoRefundSupportedBank,  String? adminNote,  String? refundReference,  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _RefundRequestRecord():
return $default(_that.id,_that.bookingId,_that.bookingCode,_that.bookingStatus,_that.bookingStartTime,_that.bookingEndTime,_that.workspaceName,_that.workspaceAddress,_that.seatCode,_that.resourceName,_that.originalPaidAmount,_that.requestedAmount,_that.approvedAmount,_that.status,_that.sourceLabel,_that.reason,_that.bankName,_that.bankBin,_that.bankAccountNumber,_that.bankAccountName,_that.needsBankInfo,_that.autoRefundSupportedBank,_that.adminNote,_that.refundReference,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int bookingId,  String bookingCode,  BookingStatus? bookingStatus,  String? bookingStartTime,  String? bookingEndTime,  String? workspaceName,  String? workspaceAddress,  String? seatCode,  String? resourceName,  double originalPaidAmount,  double requestedAmount,  double? approvedAmount,  RefundStatus status,  String? sourceLabel,  String? reason,  String? bankName,  String? bankBin,  String? bankAccountNumber,  String? bankAccountName,  bool needsBankInfo,  bool autoRefundSupportedBank,  String? adminNote,  String? refundReference,  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _RefundRequestRecord() when $default != null:
return $default(_that.id,_that.bookingId,_that.bookingCode,_that.bookingStatus,_that.bookingStartTime,_that.bookingEndTime,_that.workspaceName,_that.workspaceAddress,_that.seatCode,_that.resourceName,_that.originalPaidAmount,_that.requestedAmount,_that.approvedAmount,_that.status,_that.sourceLabel,_that.reason,_that.bankName,_that.bankBin,_that.bankAccountNumber,_that.bankAccountName,_that.needsBankInfo,_that.autoRefundSupportedBank,_that.adminNote,_that.refundReference,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _RefundRequestRecord implements RefundRequestRecord {
  const _RefundRequestRecord({required this.id, required this.bookingId, required this.bookingCode, this.bookingStatus, this.bookingStartTime, this.bookingEndTime, this.workspaceName, this.workspaceAddress, this.seatCode, this.resourceName, this.originalPaidAmount = 0, this.requestedAmount = 0, this.approvedAmount, required this.status, this.sourceLabel, this.reason, this.bankName, this.bankBin, this.bankAccountNumber, this.bankAccountName, this.needsBankInfo = false, this.autoRefundSupportedBank = false, this.adminNote, this.refundReference, this.createdAt});
  

@override final  int id;
@override final  int bookingId;
@override final  String bookingCode;
@override final  BookingStatus? bookingStatus;
@override final  String? bookingStartTime;
@override final  String? bookingEndTime;
@override final  String? workspaceName;
@override final  String? workspaceAddress;
@override final  String? seatCode;
@override final  String? resourceName;
@override@JsonKey() final  double originalPaidAmount;
@override@JsonKey() final  double requestedAmount;
@override final  double? approvedAmount;
@override final  RefundStatus status;
@override final  String? sourceLabel;
@override final  String? reason;
@override final  String? bankName;
@override final  String? bankBin;
@override final  String? bankAccountNumber;
@override final  String? bankAccountName;
@override@JsonKey() final  bool needsBankInfo;
@override@JsonKey() final  bool autoRefundSupportedBank;
@override final  String? adminNote;
@override final  String? refundReference;
@override final  String? createdAt;

/// Create a copy of RefundRequestRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RefundRequestRecordCopyWith<_RefundRequestRecord> get copyWith => __$RefundRequestRecordCopyWithImpl<_RefundRequestRecord>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefundRequestRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.bookingCode, bookingCode) || other.bookingCode == bookingCode)&&(identical(other.bookingStatus, bookingStatus) || other.bookingStatus == bookingStatus)&&(identical(other.bookingStartTime, bookingStartTime) || other.bookingStartTime == bookingStartTime)&&(identical(other.bookingEndTime, bookingEndTime) || other.bookingEndTime == bookingEndTime)&&(identical(other.workspaceName, workspaceName) || other.workspaceName == workspaceName)&&(identical(other.workspaceAddress, workspaceAddress) || other.workspaceAddress == workspaceAddress)&&(identical(other.seatCode, seatCode) || other.seatCode == seatCode)&&(identical(other.resourceName, resourceName) || other.resourceName == resourceName)&&(identical(other.originalPaidAmount, originalPaidAmount) || other.originalPaidAmount == originalPaidAmount)&&(identical(other.requestedAmount, requestedAmount) || other.requestedAmount == requestedAmount)&&(identical(other.approvedAmount, approvedAmount) || other.approvedAmount == approvedAmount)&&(identical(other.status, status) || other.status == status)&&(identical(other.sourceLabel, sourceLabel) || other.sourceLabel == sourceLabel)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.bankBin, bankBin) || other.bankBin == bankBin)&&(identical(other.bankAccountNumber, bankAccountNumber) || other.bankAccountNumber == bankAccountNumber)&&(identical(other.bankAccountName, bankAccountName) || other.bankAccountName == bankAccountName)&&(identical(other.needsBankInfo, needsBankInfo) || other.needsBankInfo == needsBankInfo)&&(identical(other.autoRefundSupportedBank, autoRefundSupportedBank) || other.autoRefundSupportedBank == autoRefundSupportedBank)&&(identical(other.adminNote, adminNote) || other.adminNote == adminNote)&&(identical(other.refundReference, refundReference) || other.refundReference == refundReference)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,bookingId,bookingCode,bookingStatus,bookingStartTime,bookingEndTime,workspaceName,workspaceAddress,seatCode,resourceName,originalPaidAmount,requestedAmount,approvedAmount,status,sourceLabel,reason,bankName,bankBin,bankAccountNumber,bankAccountName,needsBankInfo,autoRefundSupportedBank,adminNote,refundReference,createdAt]);

@override
String toString() {
  return 'RefundRequestRecord(id: $id, bookingId: $bookingId, bookingCode: $bookingCode, bookingStatus: $bookingStatus, bookingStartTime: $bookingStartTime, bookingEndTime: $bookingEndTime, workspaceName: $workspaceName, workspaceAddress: $workspaceAddress, seatCode: $seatCode, resourceName: $resourceName, originalPaidAmount: $originalPaidAmount, requestedAmount: $requestedAmount, approvedAmount: $approvedAmount, status: $status, sourceLabel: $sourceLabel, reason: $reason, bankName: $bankName, bankBin: $bankBin, bankAccountNumber: $bankAccountNumber, bankAccountName: $bankAccountName, needsBankInfo: $needsBankInfo, autoRefundSupportedBank: $autoRefundSupportedBank, adminNote: $adminNote, refundReference: $refundReference, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$RefundRequestRecordCopyWith<$Res> implements $RefundRequestRecordCopyWith<$Res> {
  factory _$RefundRequestRecordCopyWith(_RefundRequestRecord value, $Res Function(_RefundRequestRecord) _then) = __$RefundRequestRecordCopyWithImpl;
@override @useResult
$Res call({
 int id, int bookingId, String bookingCode, BookingStatus? bookingStatus, String? bookingStartTime, String? bookingEndTime, String? workspaceName, String? workspaceAddress, String? seatCode, String? resourceName, double originalPaidAmount, double requestedAmount, double? approvedAmount, RefundStatus status, String? sourceLabel, String? reason, String? bankName, String? bankBin, String? bankAccountNumber, String? bankAccountName, bool needsBankInfo, bool autoRefundSupportedBank, String? adminNote, String? refundReference, String? createdAt
});




}
/// @nodoc
class __$RefundRequestRecordCopyWithImpl<$Res>
    implements _$RefundRequestRecordCopyWith<$Res> {
  __$RefundRequestRecordCopyWithImpl(this._self, this._then);

  final _RefundRequestRecord _self;
  final $Res Function(_RefundRequestRecord) _then;

/// Create a copy of RefundRequestRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? bookingId = null,Object? bookingCode = null,Object? bookingStatus = freezed,Object? bookingStartTime = freezed,Object? bookingEndTime = freezed,Object? workspaceName = freezed,Object? workspaceAddress = freezed,Object? seatCode = freezed,Object? resourceName = freezed,Object? originalPaidAmount = null,Object? requestedAmount = null,Object? approvedAmount = freezed,Object? status = null,Object? sourceLabel = freezed,Object? reason = freezed,Object? bankName = freezed,Object? bankBin = freezed,Object? bankAccountNumber = freezed,Object? bankAccountName = freezed,Object? needsBankInfo = null,Object? autoRefundSupportedBank = null,Object? adminNote = freezed,Object? refundReference = freezed,Object? createdAt = freezed,}) {
  return _then(_RefundRequestRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as int,bookingCode: null == bookingCode ? _self.bookingCode : bookingCode // ignore: cast_nullable_to_non_nullable
as String,bookingStatus: freezed == bookingStatus ? _self.bookingStatus : bookingStatus // ignore: cast_nullable_to_non_nullable
as BookingStatus?,bookingStartTime: freezed == bookingStartTime ? _self.bookingStartTime : bookingStartTime // ignore: cast_nullable_to_non_nullable
as String?,bookingEndTime: freezed == bookingEndTime ? _self.bookingEndTime : bookingEndTime // ignore: cast_nullable_to_non_nullable
as String?,workspaceName: freezed == workspaceName ? _self.workspaceName : workspaceName // ignore: cast_nullable_to_non_nullable
as String?,workspaceAddress: freezed == workspaceAddress ? _self.workspaceAddress : workspaceAddress // ignore: cast_nullable_to_non_nullable
as String?,seatCode: freezed == seatCode ? _self.seatCode : seatCode // ignore: cast_nullable_to_non_nullable
as String?,resourceName: freezed == resourceName ? _self.resourceName : resourceName // ignore: cast_nullable_to_non_nullable
as String?,originalPaidAmount: null == originalPaidAmount ? _self.originalPaidAmount : originalPaidAmount // ignore: cast_nullable_to_non_nullable
as double,requestedAmount: null == requestedAmount ? _self.requestedAmount : requestedAmount // ignore: cast_nullable_to_non_nullable
as double,approvedAmount: freezed == approvedAmount ? _self.approvedAmount : approvedAmount // ignore: cast_nullable_to_non_nullable
as double?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RefundStatus,sourceLabel: freezed == sourceLabel ? _self.sourceLabel : sourceLabel // ignore: cast_nullable_to_non_nullable
as String?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,bankBin: freezed == bankBin ? _self.bankBin : bankBin // ignore: cast_nullable_to_non_nullable
as String?,bankAccountNumber: freezed == bankAccountNumber ? _self.bankAccountNumber : bankAccountNumber // ignore: cast_nullable_to_non_nullable
as String?,bankAccountName: freezed == bankAccountName ? _self.bankAccountName : bankAccountName // ignore: cast_nullable_to_non_nullable
as String?,needsBankInfo: null == needsBankInfo ? _self.needsBankInfo : needsBankInfo // ignore: cast_nullable_to_non_nullable
as bool,autoRefundSupportedBank: null == autoRefundSupportedBank ? _self.autoRefundSupportedBank : autoRefundSupportedBank // ignore: cast_nullable_to_non_nullable
as bool,adminNote: freezed == adminNote ? _self.adminNote : adminNote // ignore: cast_nullable_to_non_nullable
as String?,refundReference: freezed == refundReference ? _self.refundReference : refundReference // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
