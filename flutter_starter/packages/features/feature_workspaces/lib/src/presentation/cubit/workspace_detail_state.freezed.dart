// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workspace_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WorkspaceDetailState {

 bool get isLoading; WorkspaceDetail? get detail; List<WorkspaceMediaItem> get media; List<WorkspaceAmenityItem> get amenities; List<WorkspaceOperatingHour> get operatingHours; List<WorkspaceFloorSummary> get floorMaps; WorkspaceReviewsSummary? get reviews; DateTime? get selectedStart; DateTime? get selectedEnd; String? get slotValidationError; String? get errorMessage;
/// Create a copy of WorkspaceDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceDetailStateCopyWith<WorkspaceDetailState> get copyWith => _$WorkspaceDetailStateCopyWithImpl<WorkspaceDetailState>(this as WorkspaceDetailState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceDetailState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.detail, detail) || other.detail == detail)&&const DeepCollectionEquality().equals(other.media, media)&&const DeepCollectionEquality().equals(other.amenities, amenities)&&const DeepCollectionEquality().equals(other.operatingHours, operatingHours)&&const DeepCollectionEquality().equals(other.floorMaps, floorMaps)&&(identical(other.reviews, reviews) || other.reviews == reviews)&&(identical(other.selectedStart, selectedStart) || other.selectedStart == selectedStart)&&(identical(other.selectedEnd, selectedEnd) || other.selectedEnd == selectedEnd)&&(identical(other.slotValidationError, slotValidationError) || other.slotValidationError == slotValidationError)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,detail,const DeepCollectionEquality().hash(media),const DeepCollectionEquality().hash(amenities),const DeepCollectionEquality().hash(operatingHours),const DeepCollectionEquality().hash(floorMaps),reviews,selectedStart,selectedEnd,slotValidationError,errorMessage);

@override
String toString() {
  return 'WorkspaceDetailState(isLoading: $isLoading, detail: $detail, media: $media, amenities: $amenities, operatingHours: $operatingHours, floorMaps: $floorMaps, reviews: $reviews, selectedStart: $selectedStart, selectedEnd: $selectedEnd, slotValidationError: $slotValidationError, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $WorkspaceDetailStateCopyWith<$Res>  {
  factory $WorkspaceDetailStateCopyWith(WorkspaceDetailState value, $Res Function(WorkspaceDetailState) _then) = _$WorkspaceDetailStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, WorkspaceDetail? detail, List<WorkspaceMediaItem> media, List<WorkspaceAmenityItem> amenities, List<WorkspaceOperatingHour> operatingHours, List<WorkspaceFloorSummary> floorMaps, WorkspaceReviewsSummary? reviews, DateTime? selectedStart, DateTime? selectedEnd, String? slotValidationError, String? errorMessage
});


$WorkspaceDetailCopyWith<$Res>? get detail;$WorkspaceReviewsSummaryCopyWith<$Res>? get reviews;

}
/// @nodoc
class _$WorkspaceDetailStateCopyWithImpl<$Res>
    implements $WorkspaceDetailStateCopyWith<$Res> {
  _$WorkspaceDetailStateCopyWithImpl(this._self, this._then);

  final WorkspaceDetailState _self;
  final $Res Function(WorkspaceDetailState) _then;

/// Create a copy of WorkspaceDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? detail = freezed,Object? media = null,Object? amenities = null,Object? operatingHours = null,Object? floorMaps = null,Object? reviews = freezed,Object? selectedStart = freezed,Object? selectedEnd = freezed,Object? slotValidationError = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as WorkspaceDetail?,media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as List<WorkspaceMediaItem>,amenities: null == amenities ? _self.amenities : amenities // ignore: cast_nullable_to_non_nullable
as List<WorkspaceAmenityItem>,operatingHours: null == operatingHours ? _self.operatingHours : operatingHours // ignore: cast_nullable_to_non_nullable
as List<WorkspaceOperatingHour>,floorMaps: null == floorMaps ? _self.floorMaps : floorMaps // ignore: cast_nullable_to_non_nullable
as List<WorkspaceFloorSummary>,reviews: freezed == reviews ? _self.reviews : reviews // ignore: cast_nullable_to_non_nullable
as WorkspaceReviewsSummary?,selectedStart: freezed == selectedStart ? _self.selectedStart : selectedStart // ignore: cast_nullable_to_non_nullable
as DateTime?,selectedEnd: freezed == selectedEnd ? _self.selectedEnd : selectedEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,slotValidationError: freezed == slotValidationError ? _self.slotValidationError : slotValidationError // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of WorkspaceDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkspaceDetailCopyWith<$Res>? get detail {
    if (_self.detail == null) {
    return null;
  }

  return $WorkspaceDetailCopyWith<$Res>(_self.detail!, (value) {
    return _then(_self.copyWith(detail: value));
  });
}/// Create a copy of WorkspaceDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkspaceReviewsSummaryCopyWith<$Res>? get reviews {
    if (_self.reviews == null) {
    return null;
  }

  return $WorkspaceReviewsSummaryCopyWith<$Res>(_self.reviews!, (value) {
    return _then(_self.copyWith(reviews: value));
  });
}
}


/// Adds pattern-matching-related methods to [WorkspaceDetailState].
extension WorkspaceDetailStatePatterns on WorkspaceDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceDetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceDetailState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceDetailState value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceDetailState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceDetailState value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceDetailState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  WorkspaceDetail? detail,  List<WorkspaceMediaItem> media,  List<WorkspaceAmenityItem> amenities,  List<WorkspaceOperatingHour> operatingHours,  List<WorkspaceFloorSummary> floorMaps,  WorkspaceReviewsSummary? reviews,  DateTime? selectedStart,  DateTime? selectedEnd,  String? slotValidationError,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceDetailState() when $default != null:
return $default(_that.isLoading,_that.detail,_that.media,_that.amenities,_that.operatingHours,_that.floorMaps,_that.reviews,_that.selectedStart,_that.selectedEnd,_that.slotValidationError,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  WorkspaceDetail? detail,  List<WorkspaceMediaItem> media,  List<WorkspaceAmenityItem> amenities,  List<WorkspaceOperatingHour> operatingHours,  List<WorkspaceFloorSummary> floorMaps,  WorkspaceReviewsSummary? reviews,  DateTime? selectedStart,  DateTime? selectedEnd,  String? slotValidationError,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceDetailState():
return $default(_that.isLoading,_that.detail,_that.media,_that.amenities,_that.operatingHours,_that.floorMaps,_that.reviews,_that.selectedStart,_that.selectedEnd,_that.slotValidationError,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  WorkspaceDetail? detail,  List<WorkspaceMediaItem> media,  List<WorkspaceAmenityItem> amenities,  List<WorkspaceOperatingHour> operatingHours,  List<WorkspaceFloorSummary> floorMaps,  WorkspaceReviewsSummary? reviews,  DateTime? selectedStart,  DateTime? selectedEnd,  String? slotValidationError,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceDetailState() when $default != null:
return $default(_that.isLoading,_that.detail,_that.media,_that.amenities,_that.operatingHours,_that.floorMaps,_that.reviews,_that.selectedStart,_that.selectedEnd,_that.slotValidationError,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceDetailState implements WorkspaceDetailState {
  const _WorkspaceDetailState({this.isLoading = false, this.detail, final  List<WorkspaceMediaItem> media = const <WorkspaceMediaItem>[], final  List<WorkspaceAmenityItem> amenities = const <WorkspaceAmenityItem>[], final  List<WorkspaceOperatingHour> operatingHours = const <WorkspaceOperatingHour>[], final  List<WorkspaceFloorSummary> floorMaps = const <WorkspaceFloorSummary>[], this.reviews, this.selectedStart, this.selectedEnd, this.slotValidationError, this.errorMessage}): _media = media,_amenities = amenities,_operatingHours = operatingHours,_floorMaps = floorMaps;
  

@override@JsonKey() final  bool isLoading;
@override final  WorkspaceDetail? detail;
 final  List<WorkspaceMediaItem> _media;
@override@JsonKey() List<WorkspaceMediaItem> get media {
  if (_media is EqualUnmodifiableListView) return _media;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_media);
}

 final  List<WorkspaceAmenityItem> _amenities;
@override@JsonKey() List<WorkspaceAmenityItem> get amenities {
  if (_amenities is EqualUnmodifiableListView) return _amenities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_amenities);
}

 final  List<WorkspaceOperatingHour> _operatingHours;
@override@JsonKey() List<WorkspaceOperatingHour> get operatingHours {
  if (_operatingHours is EqualUnmodifiableListView) return _operatingHours;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_operatingHours);
}

 final  List<WorkspaceFloorSummary> _floorMaps;
@override@JsonKey() List<WorkspaceFloorSummary> get floorMaps {
  if (_floorMaps is EqualUnmodifiableListView) return _floorMaps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_floorMaps);
}

@override final  WorkspaceReviewsSummary? reviews;
@override final  DateTime? selectedStart;
@override final  DateTime? selectedEnd;
@override final  String? slotValidationError;
@override final  String? errorMessage;

/// Create a copy of WorkspaceDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceDetailStateCopyWith<_WorkspaceDetailState> get copyWith => __$WorkspaceDetailStateCopyWithImpl<_WorkspaceDetailState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceDetailState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.detail, detail) || other.detail == detail)&&const DeepCollectionEquality().equals(other._media, _media)&&const DeepCollectionEquality().equals(other._amenities, _amenities)&&const DeepCollectionEquality().equals(other._operatingHours, _operatingHours)&&const DeepCollectionEquality().equals(other._floorMaps, _floorMaps)&&(identical(other.reviews, reviews) || other.reviews == reviews)&&(identical(other.selectedStart, selectedStart) || other.selectedStart == selectedStart)&&(identical(other.selectedEnd, selectedEnd) || other.selectedEnd == selectedEnd)&&(identical(other.slotValidationError, slotValidationError) || other.slotValidationError == slotValidationError)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,detail,const DeepCollectionEquality().hash(_media),const DeepCollectionEquality().hash(_amenities),const DeepCollectionEquality().hash(_operatingHours),const DeepCollectionEquality().hash(_floorMaps),reviews,selectedStart,selectedEnd,slotValidationError,errorMessage);

@override
String toString() {
  return 'WorkspaceDetailState(isLoading: $isLoading, detail: $detail, media: $media, amenities: $amenities, operatingHours: $operatingHours, floorMaps: $floorMaps, reviews: $reviews, selectedStart: $selectedStart, selectedEnd: $selectedEnd, slotValidationError: $slotValidationError, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceDetailStateCopyWith<$Res> implements $WorkspaceDetailStateCopyWith<$Res> {
  factory _$WorkspaceDetailStateCopyWith(_WorkspaceDetailState value, $Res Function(_WorkspaceDetailState) _then) = __$WorkspaceDetailStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, WorkspaceDetail? detail, List<WorkspaceMediaItem> media, List<WorkspaceAmenityItem> amenities, List<WorkspaceOperatingHour> operatingHours, List<WorkspaceFloorSummary> floorMaps, WorkspaceReviewsSummary? reviews, DateTime? selectedStart, DateTime? selectedEnd, String? slotValidationError, String? errorMessage
});


@override $WorkspaceDetailCopyWith<$Res>? get detail;@override $WorkspaceReviewsSummaryCopyWith<$Res>? get reviews;

}
/// @nodoc
class __$WorkspaceDetailStateCopyWithImpl<$Res>
    implements _$WorkspaceDetailStateCopyWith<$Res> {
  __$WorkspaceDetailStateCopyWithImpl(this._self, this._then);

  final _WorkspaceDetailState _self;
  final $Res Function(_WorkspaceDetailState) _then;

/// Create a copy of WorkspaceDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? detail = freezed,Object? media = null,Object? amenities = null,Object? operatingHours = null,Object? floorMaps = null,Object? reviews = freezed,Object? selectedStart = freezed,Object? selectedEnd = freezed,Object? slotValidationError = freezed,Object? errorMessage = freezed,}) {
  return _then(_WorkspaceDetailState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as WorkspaceDetail?,media: null == media ? _self._media : media // ignore: cast_nullable_to_non_nullable
as List<WorkspaceMediaItem>,amenities: null == amenities ? _self._amenities : amenities // ignore: cast_nullable_to_non_nullable
as List<WorkspaceAmenityItem>,operatingHours: null == operatingHours ? _self._operatingHours : operatingHours // ignore: cast_nullable_to_non_nullable
as List<WorkspaceOperatingHour>,floorMaps: null == floorMaps ? _self._floorMaps : floorMaps // ignore: cast_nullable_to_non_nullable
as List<WorkspaceFloorSummary>,reviews: freezed == reviews ? _self.reviews : reviews // ignore: cast_nullable_to_non_nullable
as WorkspaceReviewsSummary?,selectedStart: freezed == selectedStart ? _self.selectedStart : selectedStart // ignore: cast_nullable_to_non_nullable
as DateTime?,selectedEnd: freezed == selectedEnd ? _self.selectedEnd : selectedEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,slotValidationError: freezed == slotValidationError ? _self.slotValidationError : slotValidationError // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of WorkspaceDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkspaceDetailCopyWith<$Res>? get detail {
    if (_self.detail == null) {
    return null;
  }

  return $WorkspaceDetailCopyWith<$Res>(_self.detail!, (value) {
    return _then(_self.copyWith(detail: value));
  });
}/// Create a copy of WorkspaceDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkspaceReviewsSummaryCopyWith<$Res>? get reviews {
    if (_self.reviews == null) {
    return null;
  }

  return $WorkspaceReviewsSummaryCopyWith<$Res>(_self.reviews!, (value) {
    return _then(_self.copyWith(reviews: value));
  });
}
}

// dart format on
