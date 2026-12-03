// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_review_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookingReviewState {

 int? get workspaceId; int? get resourceId; String get startTime; String get endTime; PriceType get priceType; int get partySize; String get notes; List<BookingAddonOption> get availableAddons; List<int> get selectedAmenityIds; PriceCalculation? get priceCalculation; HoldResourceResult? get activeHold; BookingRecord? get createdBooking; int get remainingSeconds; bool get holdExpired; bool get isLoading; bool get isHolding; bool get isSubmitting; bool get isConflict; String? get errorMessage; String? get infoMessage;
/// Create a copy of BookingReviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingReviewStateCopyWith<BookingReviewState> get copyWith => _$BookingReviewStateCopyWithImpl<BookingReviewState>(this as BookingReviewState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingReviewState&&(identical(other.workspaceId, workspaceId) || other.workspaceId == workspaceId)&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.priceType, priceType) || other.priceType == priceType)&&(identical(other.partySize, partySize) || other.partySize == partySize)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other.availableAddons, availableAddons)&&const DeepCollectionEquality().equals(other.selectedAmenityIds, selectedAmenityIds)&&(identical(other.priceCalculation, priceCalculation) || other.priceCalculation == priceCalculation)&&(identical(other.activeHold, activeHold) || other.activeHold == activeHold)&&(identical(other.createdBooking, createdBooking) || other.createdBooking == createdBooking)&&(identical(other.remainingSeconds, remainingSeconds) || other.remainingSeconds == remainingSeconds)&&(identical(other.holdExpired, holdExpired) || other.holdExpired == holdExpired)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isHolding, isHolding) || other.isHolding == isHolding)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.isConflict, isConflict) || other.isConflict == isConflict)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.infoMessage, infoMessage) || other.infoMessage == infoMessage));
}


@override
int get hashCode => Object.hashAll([runtimeType,workspaceId,resourceId,startTime,endTime,priceType,partySize,notes,const DeepCollectionEquality().hash(availableAddons),const DeepCollectionEquality().hash(selectedAmenityIds),priceCalculation,activeHold,createdBooking,remainingSeconds,holdExpired,isLoading,isHolding,isSubmitting,isConflict,errorMessage,infoMessage]);

@override
String toString() {
  return 'BookingReviewState(workspaceId: $workspaceId, resourceId: $resourceId, startTime: $startTime, endTime: $endTime, priceType: $priceType, partySize: $partySize, notes: $notes, availableAddons: $availableAddons, selectedAmenityIds: $selectedAmenityIds, priceCalculation: $priceCalculation, activeHold: $activeHold, createdBooking: $createdBooking, remainingSeconds: $remainingSeconds, holdExpired: $holdExpired, isLoading: $isLoading, isHolding: $isHolding, isSubmitting: $isSubmitting, isConflict: $isConflict, errorMessage: $errorMessage, infoMessage: $infoMessage)';
}


}

/// @nodoc
abstract mixin class $BookingReviewStateCopyWith<$Res>  {
  factory $BookingReviewStateCopyWith(BookingReviewState value, $Res Function(BookingReviewState) _then) = _$BookingReviewStateCopyWithImpl;
@useResult
$Res call({
 int? workspaceId, int? resourceId, String startTime, String endTime, PriceType priceType, int partySize, String notes, List<BookingAddonOption> availableAddons, List<int> selectedAmenityIds, PriceCalculation? priceCalculation, HoldResourceResult? activeHold, BookingRecord? createdBooking, int remainingSeconds, bool holdExpired, bool isLoading, bool isHolding, bool isSubmitting, bool isConflict, String? errorMessage, String? infoMessage
});


$PriceCalculationCopyWith<$Res>? get priceCalculation;$HoldResourceResultCopyWith<$Res>? get activeHold;$BookingRecordCopyWith<$Res>? get createdBooking;

}
/// @nodoc
class _$BookingReviewStateCopyWithImpl<$Res>
    implements $BookingReviewStateCopyWith<$Res> {
  _$BookingReviewStateCopyWithImpl(this._self, this._then);

  final BookingReviewState _self;
  final $Res Function(BookingReviewState) _then;

/// Create a copy of BookingReviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workspaceId = freezed,Object? resourceId = freezed,Object? startTime = null,Object? endTime = null,Object? priceType = null,Object? partySize = null,Object? notes = null,Object? availableAddons = null,Object? selectedAmenityIds = null,Object? priceCalculation = freezed,Object? activeHold = freezed,Object? createdBooking = freezed,Object? remainingSeconds = null,Object? holdExpired = null,Object? isLoading = null,Object? isHolding = null,Object? isSubmitting = null,Object? isConflict = null,Object? errorMessage = freezed,Object? infoMessage = freezed,}) {
  return _then(_self.copyWith(
workspaceId: freezed == workspaceId ? _self.workspaceId : workspaceId // ignore: cast_nullable_to_non_nullable
as int?,resourceId: freezed == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as int?,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String,priceType: null == priceType ? _self.priceType : priceType // ignore: cast_nullable_to_non_nullable
as PriceType,partySize: null == partySize ? _self.partySize : partySize // ignore: cast_nullable_to_non_nullable
as int,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,availableAddons: null == availableAddons ? _self.availableAddons : availableAddons // ignore: cast_nullable_to_non_nullable
as List<BookingAddonOption>,selectedAmenityIds: null == selectedAmenityIds ? _self.selectedAmenityIds : selectedAmenityIds // ignore: cast_nullable_to_non_nullable
as List<int>,priceCalculation: freezed == priceCalculation ? _self.priceCalculation : priceCalculation // ignore: cast_nullable_to_non_nullable
as PriceCalculation?,activeHold: freezed == activeHold ? _self.activeHold : activeHold // ignore: cast_nullable_to_non_nullable
as HoldResourceResult?,createdBooking: freezed == createdBooking ? _self.createdBooking : createdBooking // ignore: cast_nullable_to_non_nullable
as BookingRecord?,remainingSeconds: null == remainingSeconds ? _self.remainingSeconds : remainingSeconds // ignore: cast_nullable_to_non_nullable
as int,holdExpired: null == holdExpired ? _self.holdExpired : holdExpired // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isHolding: null == isHolding ? _self.isHolding : isHolding // ignore: cast_nullable_to_non_nullable
as bool,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,isConflict: null == isConflict ? _self.isConflict : isConflict // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,infoMessage: freezed == infoMessage ? _self.infoMessage : infoMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of BookingReviewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PriceCalculationCopyWith<$Res>? get priceCalculation {
    if (_self.priceCalculation == null) {
    return null;
  }

  return $PriceCalculationCopyWith<$Res>(_self.priceCalculation!, (value) {
    return _then(_self.copyWith(priceCalculation: value));
  });
}/// Create a copy of BookingReviewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HoldResourceResultCopyWith<$Res>? get activeHold {
    if (_self.activeHold == null) {
    return null;
  }

  return $HoldResourceResultCopyWith<$Res>(_self.activeHold!, (value) {
    return _then(_self.copyWith(activeHold: value));
  });
}/// Create a copy of BookingReviewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingRecordCopyWith<$Res>? get createdBooking {
    if (_self.createdBooking == null) {
    return null;
  }

  return $BookingRecordCopyWith<$Res>(_self.createdBooking!, (value) {
    return _then(_self.copyWith(createdBooking: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookingReviewState].
extension BookingReviewStatePatterns on BookingReviewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingReviewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingReviewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingReviewState value)  $default,){
final _that = this;
switch (_that) {
case _BookingReviewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingReviewState value)?  $default,){
final _that = this;
switch (_that) {
case _BookingReviewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? workspaceId,  int? resourceId,  String startTime,  String endTime,  PriceType priceType,  int partySize,  String notes,  List<BookingAddonOption> availableAddons,  List<int> selectedAmenityIds,  PriceCalculation? priceCalculation,  HoldResourceResult? activeHold,  BookingRecord? createdBooking,  int remainingSeconds,  bool holdExpired,  bool isLoading,  bool isHolding,  bool isSubmitting,  bool isConflict,  String? errorMessage,  String? infoMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingReviewState() when $default != null:
return $default(_that.workspaceId,_that.resourceId,_that.startTime,_that.endTime,_that.priceType,_that.partySize,_that.notes,_that.availableAddons,_that.selectedAmenityIds,_that.priceCalculation,_that.activeHold,_that.createdBooking,_that.remainingSeconds,_that.holdExpired,_that.isLoading,_that.isHolding,_that.isSubmitting,_that.isConflict,_that.errorMessage,_that.infoMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? workspaceId,  int? resourceId,  String startTime,  String endTime,  PriceType priceType,  int partySize,  String notes,  List<BookingAddonOption> availableAddons,  List<int> selectedAmenityIds,  PriceCalculation? priceCalculation,  HoldResourceResult? activeHold,  BookingRecord? createdBooking,  int remainingSeconds,  bool holdExpired,  bool isLoading,  bool isHolding,  bool isSubmitting,  bool isConflict,  String? errorMessage,  String? infoMessage)  $default,) {final _that = this;
switch (_that) {
case _BookingReviewState():
return $default(_that.workspaceId,_that.resourceId,_that.startTime,_that.endTime,_that.priceType,_that.partySize,_that.notes,_that.availableAddons,_that.selectedAmenityIds,_that.priceCalculation,_that.activeHold,_that.createdBooking,_that.remainingSeconds,_that.holdExpired,_that.isLoading,_that.isHolding,_that.isSubmitting,_that.isConflict,_that.errorMessage,_that.infoMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? workspaceId,  int? resourceId,  String startTime,  String endTime,  PriceType priceType,  int partySize,  String notes,  List<BookingAddonOption> availableAddons,  List<int> selectedAmenityIds,  PriceCalculation? priceCalculation,  HoldResourceResult? activeHold,  BookingRecord? createdBooking,  int remainingSeconds,  bool holdExpired,  bool isLoading,  bool isHolding,  bool isSubmitting,  bool isConflict,  String? errorMessage,  String? infoMessage)?  $default,) {final _that = this;
switch (_that) {
case _BookingReviewState() when $default != null:
return $default(_that.workspaceId,_that.resourceId,_that.startTime,_that.endTime,_that.priceType,_that.partySize,_that.notes,_that.availableAddons,_that.selectedAmenityIds,_that.priceCalculation,_that.activeHold,_that.createdBooking,_that.remainingSeconds,_that.holdExpired,_that.isLoading,_that.isHolding,_that.isSubmitting,_that.isConflict,_that.errorMessage,_that.infoMessage);case _:
  return null;

}
}

}

/// @nodoc


class _BookingReviewState implements BookingReviewState {
  const _BookingReviewState({this.workspaceId, this.resourceId, required this.startTime, required this.endTime, this.priceType = PriceType.hourly, this.partySize = 1, this.notes = '', final  List<BookingAddonOption> availableAddons = const <BookingAddonOption>[], final  List<int> selectedAmenityIds = const <int>[], this.priceCalculation, this.activeHold, this.createdBooking, this.remainingSeconds = 0, this.holdExpired = false, this.isLoading = false, this.isHolding = false, this.isSubmitting = false, this.isConflict = false, this.errorMessage, this.infoMessage}): _availableAddons = availableAddons,_selectedAmenityIds = selectedAmenityIds;
  

@override final  int? workspaceId;
@override final  int? resourceId;
@override final  String startTime;
@override final  String endTime;
@override@JsonKey() final  PriceType priceType;
@override@JsonKey() final  int partySize;
@override@JsonKey() final  String notes;
 final  List<BookingAddonOption> _availableAddons;
@override@JsonKey() List<BookingAddonOption> get availableAddons {
  if (_availableAddons is EqualUnmodifiableListView) return _availableAddons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_availableAddons);
}

 final  List<int> _selectedAmenityIds;
@override@JsonKey() List<int> get selectedAmenityIds {
  if (_selectedAmenityIds is EqualUnmodifiableListView) return _selectedAmenityIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_selectedAmenityIds);
}

@override final  PriceCalculation? priceCalculation;
@override final  HoldResourceResult? activeHold;
@override final  BookingRecord? createdBooking;
@override@JsonKey() final  int remainingSeconds;
@override@JsonKey() final  bool holdExpired;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isHolding;
@override@JsonKey() final  bool isSubmitting;
@override@JsonKey() final  bool isConflict;
@override final  String? errorMessage;
@override final  String? infoMessage;

/// Create a copy of BookingReviewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingReviewStateCopyWith<_BookingReviewState> get copyWith => __$BookingReviewStateCopyWithImpl<_BookingReviewState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingReviewState&&(identical(other.workspaceId, workspaceId) || other.workspaceId == workspaceId)&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.priceType, priceType) || other.priceType == priceType)&&(identical(other.partySize, partySize) || other.partySize == partySize)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other._availableAddons, _availableAddons)&&const DeepCollectionEquality().equals(other._selectedAmenityIds, _selectedAmenityIds)&&(identical(other.priceCalculation, priceCalculation) || other.priceCalculation == priceCalculation)&&(identical(other.activeHold, activeHold) || other.activeHold == activeHold)&&(identical(other.createdBooking, createdBooking) || other.createdBooking == createdBooking)&&(identical(other.remainingSeconds, remainingSeconds) || other.remainingSeconds == remainingSeconds)&&(identical(other.holdExpired, holdExpired) || other.holdExpired == holdExpired)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isHolding, isHolding) || other.isHolding == isHolding)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.isConflict, isConflict) || other.isConflict == isConflict)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.infoMessage, infoMessage) || other.infoMessage == infoMessage));
}


@override
int get hashCode => Object.hashAll([runtimeType,workspaceId,resourceId,startTime,endTime,priceType,partySize,notes,const DeepCollectionEquality().hash(_availableAddons),const DeepCollectionEquality().hash(_selectedAmenityIds),priceCalculation,activeHold,createdBooking,remainingSeconds,holdExpired,isLoading,isHolding,isSubmitting,isConflict,errorMessage,infoMessage]);

@override
String toString() {
  return 'BookingReviewState(workspaceId: $workspaceId, resourceId: $resourceId, startTime: $startTime, endTime: $endTime, priceType: $priceType, partySize: $partySize, notes: $notes, availableAddons: $availableAddons, selectedAmenityIds: $selectedAmenityIds, priceCalculation: $priceCalculation, activeHold: $activeHold, createdBooking: $createdBooking, remainingSeconds: $remainingSeconds, holdExpired: $holdExpired, isLoading: $isLoading, isHolding: $isHolding, isSubmitting: $isSubmitting, isConflict: $isConflict, errorMessage: $errorMessage, infoMessage: $infoMessage)';
}


}

/// @nodoc
abstract mixin class _$BookingReviewStateCopyWith<$Res> implements $BookingReviewStateCopyWith<$Res> {
  factory _$BookingReviewStateCopyWith(_BookingReviewState value, $Res Function(_BookingReviewState) _then) = __$BookingReviewStateCopyWithImpl;
@override @useResult
$Res call({
 int? workspaceId, int? resourceId, String startTime, String endTime, PriceType priceType, int partySize, String notes, List<BookingAddonOption> availableAddons, List<int> selectedAmenityIds, PriceCalculation? priceCalculation, HoldResourceResult? activeHold, BookingRecord? createdBooking, int remainingSeconds, bool holdExpired, bool isLoading, bool isHolding, bool isSubmitting, bool isConflict, String? errorMessage, String? infoMessage
});


@override $PriceCalculationCopyWith<$Res>? get priceCalculation;@override $HoldResourceResultCopyWith<$Res>? get activeHold;@override $BookingRecordCopyWith<$Res>? get createdBooking;

}
/// @nodoc
class __$BookingReviewStateCopyWithImpl<$Res>
    implements _$BookingReviewStateCopyWith<$Res> {
  __$BookingReviewStateCopyWithImpl(this._self, this._then);

  final _BookingReviewState _self;
  final $Res Function(_BookingReviewState) _then;

/// Create a copy of BookingReviewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workspaceId = freezed,Object? resourceId = freezed,Object? startTime = null,Object? endTime = null,Object? priceType = null,Object? partySize = null,Object? notes = null,Object? availableAddons = null,Object? selectedAmenityIds = null,Object? priceCalculation = freezed,Object? activeHold = freezed,Object? createdBooking = freezed,Object? remainingSeconds = null,Object? holdExpired = null,Object? isLoading = null,Object? isHolding = null,Object? isSubmitting = null,Object? isConflict = null,Object? errorMessage = freezed,Object? infoMessage = freezed,}) {
  return _then(_BookingReviewState(
workspaceId: freezed == workspaceId ? _self.workspaceId : workspaceId // ignore: cast_nullable_to_non_nullable
as int?,resourceId: freezed == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as int?,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String,priceType: null == priceType ? _self.priceType : priceType // ignore: cast_nullable_to_non_nullable
as PriceType,partySize: null == partySize ? _self.partySize : partySize // ignore: cast_nullable_to_non_nullable
as int,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,availableAddons: null == availableAddons ? _self._availableAddons : availableAddons // ignore: cast_nullable_to_non_nullable
as List<BookingAddonOption>,selectedAmenityIds: null == selectedAmenityIds ? _self._selectedAmenityIds : selectedAmenityIds // ignore: cast_nullable_to_non_nullable
as List<int>,priceCalculation: freezed == priceCalculation ? _self.priceCalculation : priceCalculation // ignore: cast_nullable_to_non_nullable
as PriceCalculation?,activeHold: freezed == activeHold ? _self.activeHold : activeHold // ignore: cast_nullable_to_non_nullable
as HoldResourceResult?,createdBooking: freezed == createdBooking ? _self.createdBooking : createdBooking // ignore: cast_nullable_to_non_nullable
as BookingRecord?,remainingSeconds: null == remainingSeconds ? _self.remainingSeconds : remainingSeconds // ignore: cast_nullable_to_non_nullable
as int,holdExpired: null == holdExpired ? _self.holdExpired : holdExpired // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isHolding: null == isHolding ? _self.isHolding : isHolding // ignore: cast_nullable_to_non_nullable
as bool,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,isConflict: null == isConflict ? _self.isConflict : isConflict // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,infoMessage: freezed == infoMessage ? _self.infoMessage : infoMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of BookingReviewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PriceCalculationCopyWith<$Res>? get priceCalculation {
    if (_self.priceCalculation == null) {
    return null;
  }

  return $PriceCalculationCopyWith<$Res>(_self.priceCalculation!, (value) {
    return _then(_self.copyWith(priceCalculation: value));
  });
}/// Create a copy of BookingReviewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HoldResourceResultCopyWith<$Res>? get activeHold {
    if (_self.activeHold == null) {
    return null;
  }

  return $HoldResourceResultCopyWith<$Res>(_self.activeHold!, (value) {
    return _then(_self.copyWith(activeHold: value));
  });
}/// Create a copy of BookingReviewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingRecordCopyWith<$Res>? get createdBooking {
    if (_self.createdBooking == null) {
    return null;
  }

  return $BookingRecordCopyWith<$Res>(_self.createdBooking!, (value) {
    return _then(_self.copyWith(createdBooking: value));
  });
}
}

// dart format on
