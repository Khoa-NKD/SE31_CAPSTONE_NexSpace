// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'seats_selection_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SeatsSelectionState {

 int get workspaceId; String get startTime; String get endTime; PriceType get priceType; SeatsViewMode get viewMode; List<FloorPlanLayout> get floors; int get selectedFloorIndex; Map<int, ResourceAvailability> get availabilityByResourceId; SeatCategory? get categoryFilter; FloorResourceNode? get selectedResource; PublicResourceDetail? get selectedResourceDetail; bool get isLoading; bool get isLoadingDetail; bool get isSseConnected; String? get sseNotice; String? get errorMessage;
/// Create a copy of SeatsSelectionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeatsSelectionStateCopyWith<SeatsSelectionState> get copyWith => _$SeatsSelectionStateCopyWithImpl<SeatsSelectionState>(this as SeatsSelectionState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeatsSelectionState&&(identical(other.workspaceId, workspaceId) || other.workspaceId == workspaceId)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.priceType, priceType) || other.priceType == priceType)&&(identical(other.viewMode, viewMode) || other.viewMode == viewMode)&&const DeepCollectionEquality().equals(other.floors, floors)&&(identical(other.selectedFloorIndex, selectedFloorIndex) || other.selectedFloorIndex == selectedFloorIndex)&&const DeepCollectionEquality().equals(other.availabilityByResourceId, availabilityByResourceId)&&(identical(other.categoryFilter, categoryFilter) || other.categoryFilter == categoryFilter)&&(identical(other.selectedResource, selectedResource) || other.selectedResource == selectedResource)&&(identical(other.selectedResourceDetail, selectedResourceDetail) || other.selectedResourceDetail == selectedResourceDetail)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingDetail, isLoadingDetail) || other.isLoadingDetail == isLoadingDetail)&&(identical(other.isSseConnected, isSseConnected) || other.isSseConnected == isSseConnected)&&(identical(other.sseNotice, sseNotice) || other.sseNotice == sseNotice)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,workspaceId,startTime,endTime,priceType,viewMode,const DeepCollectionEquality().hash(floors),selectedFloorIndex,const DeepCollectionEquality().hash(availabilityByResourceId),categoryFilter,selectedResource,selectedResourceDetail,isLoading,isLoadingDetail,isSseConnected,sseNotice,errorMessage);

@override
String toString() {
  return 'SeatsSelectionState(workspaceId: $workspaceId, startTime: $startTime, endTime: $endTime, priceType: $priceType, viewMode: $viewMode, floors: $floors, selectedFloorIndex: $selectedFloorIndex, availabilityByResourceId: $availabilityByResourceId, categoryFilter: $categoryFilter, selectedResource: $selectedResource, selectedResourceDetail: $selectedResourceDetail, isLoading: $isLoading, isLoadingDetail: $isLoadingDetail, isSseConnected: $isSseConnected, sseNotice: $sseNotice, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $SeatsSelectionStateCopyWith<$Res>  {
  factory $SeatsSelectionStateCopyWith(SeatsSelectionState value, $Res Function(SeatsSelectionState) _then) = _$SeatsSelectionStateCopyWithImpl;
@useResult
$Res call({
 int workspaceId, String startTime, String endTime, PriceType priceType, SeatsViewMode viewMode, List<FloorPlanLayout> floors, int selectedFloorIndex, Map<int, ResourceAvailability> availabilityByResourceId, SeatCategory? categoryFilter, FloorResourceNode? selectedResource, PublicResourceDetail? selectedResourceDetail, bool isLoading, bool isLoadingDetail, bool isSseConnected, String? sseNotice, String? errorMessage
});


$FloorResourceNodeCopyWith<$Res>? get selectedResource;$PublicResourceDetailCopyWith<$Res>? get selectedResourceDetail;

}
/// @nodoc
class _$SeatsSelectionStateCopyWithImpl<$Res>
    implements $SeatsSelectionStateCopyWith<$Res> {
  _$SeatsSelectionStateCopyWithImpl(this._self, this._then);

  final SeatsSelectionState _self;
  final $Res Function(SeatsSelectionState) _then;

/// Create a copy of SeatsSelectionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workspaceId = null,Object? startTime = null,Object? endTime = null,Object? priceType = null,Object? viewMode = null,Object? floors = null,Object? selectedFloorIndex = null,Object? availabilityByResourceId = null,Object? categoryFilter = freezed,Object? selectedResource = freezed,Object? selectedResourceDetail = freezed,Object? isLoading = null,Object? isLoadingDetail = null,Object? isSseConnected = null,Object? sseNotice = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
workspaceId: null == workspaceId ? _self.workspaceId : workspaceId // ignore: cast_nullable_to_non_nullable
as int,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String,priceType: null == priceType ? _self.priceType : priceType // ignore: cast_nullable_to_non_nullable
as PriceType,viewMode: null == viewMode ? _self.viewMode : viewMode // ignore: cast_nullable_to_non_nullable
as SeatsViewMode,floors: null == floors ? _self.floors : floors // ignore: cast_nullable_to_non_nullable
as List<FloorPlanLayout>,selectedFloorIndex: null == selectedFloorIndex ? _self.selectedFloorIndex : selectedFloorIndex // ignore: cast_nullable_to_non_nullable
as int,availabilityByResourceId: null == availabilityByResourceId ? _self.availabilityByResourceId : availabilityByResourceId // ignore: cast_nullable_to_non_nullable
as Map<int, ResourceAvailability>,categoryFilter: freezed == categoryFilter ? _self.categoryFilter : categoryFilter // ignore: cast_nullable_to_non_nullable
as SeatCategory?,selectedResource: freezed == selectedResource ? _self.selectedResource : selectedResource // ignore: cast_nullable_to_non_nullable
as FloorResourceNode?,selectedResourceDetail: freezed == selectedResourceDetail ? _self.selectedResourceDetail : selectedResourceDetail // ignore: cast_nullable_to_non_nullable
as PublicResourceDetail?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingDetail: null == isLoadingDetail ? _self.isLoadingDetail : isLoadingDetail // ignore: cast_nullable_to_non_nullable
as bool,isSseConnected: null == isSseConnected ? _self.isSseConnected : isSseConnected // ignore: cast_nullable_to_non_nullable
as bool,sseNotice: freezed == sseNotice ? _self.sseNotice : sseNotice // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of SeatsSelectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FloorResourceNodeCopyWith<$Res>? get selectedResource {
    if (_self.selectedResource == null) {
    return null;
  }

  return $FloorResourceNodeCopyWith<$Res>(_self.selectedResource!, (value) {
    return _then(_self.copyWith(selectedResource: value));
  });
}/// Create a copy of SeatsSelectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PublicResourceDetailCopyWith<$Res>? get selectedResourceDetail {
    if (_self.selectedResourceDetail == null) {
    return null;
  }

  return $PublicResourceDetailCopyWith<$Res>(_self.selectedResourceDetail!, (value) {
    return _then(_self.copyWith(selectedResourceDetail: value));
  });
}
}


/// Adds pattern-matching-related methods to [SeatsSelectionState].
extension SeatsSelectionStatePatterns on SeatsSelectionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SeatsSelectionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SeatsSelectionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SeatsSelectionState value)  $default,){
final _that = this;
switch (_that) {
case _SeatsSelectionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SeatsSelectionState value)?  $default,){
final _that = this;
switch (_that) {
case _SeatsSelectionState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int workspaceId,  String startTime,  String endTime,  PriceType priceType,  SeatsViewMode viewMode,  List<FloorPlanLayout> floors,  int selectedFloorIndex,  Map<int, ResourceAvailability> availabilityByResourceId,  SeatCategory? categoryFilter,  FloorResourceNode? selectedResource,  PublicResourceDetail? selectedResourceDetail,  bool isLoading,  bool isLoadingDetail,  bool isSseConnected,  String? sseNotice,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SeatsSelectionState() when $default != null:
return $default(_that.workspaceId,_that.startTime,_that.endTime,_that.priceType,_that.viewMode,_that.floors,_that.selectedFloorIndex,_that.availabilityByResourceId,_that.categoryFilter,_that.selectedResource,_that.selectedResourceDetail,_that.isLoading,_that.isLoadingDetail,_that.isSseConnected,_that.sseNotice,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int workspaceId,  String startTime,  String endTime,  PriceType priceType,  SeatsViewMode viewMode,  List<FloorPlanLayout> floors,  int selectedFloorIndex,  Map<int, ResourceAvailability> availabilityByResourceId,  SeatCategory? categoryFilter,  FloorResourceNode? selectedResource,  PublicResourceDetail? selectedResourceDetail,  bool isLoading,  bool isLoadingDetail,  bool isSseConnected,  String? sseNotice,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _SeatsSelectionState():
return $default(_that.workspaceId,_that.startTime,_that.endTime,_that.priceType,_that.viewMode,_that.floors,_that.selectedFloorIndex,_that.availabilityByResourceId,_that.categoryFilter,_that.selectedResource,_that.selectedResourceDetail,_that.isLoading,_that.isLoadingDetail,_that.isSseConnected,_that.sseNotice,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int workspaceId,  String startTime,  String endTime,  PriceType priceType,  SeatsViewMode viewMode,  List<FloorPlanLayout> floors,  int selectedFloorIndex,  Map<int, ResourceAvailability> availabilityByResourceId,  SeatCategory? categoryFilter,  FloorResourceNode? selectedResource,  PublicResourceDetail? selectedResourceDetail,  bool isLoading,  bool isLoadingDetail,  bool isSseConnected,  String? sseNotice,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _SeatsSelectionState() when $default != null:
return $default(_that.workspaceId,_that.startTime,_that.endTime,_that.priceType,_that.viewMode,_that.floors,_that.selectedFloorIndex,_that.availabilityByResourceId,_that.categoryFilter,_that.selectedResource,_that.selectedResourceDetail,_that.isLoading,_that.isLoadingDetail,_that.isSseConnected,_that.sseNotice,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _SeatsSelectionState implements SeatsSelectionState {
  const _SeatsSelectionState({required this.workspaceId, required this.startTime, required this.endTime, this.priceType = PriceType.hourly, this.viewMode = SeatsViewMode.map2d, final  List<FloorPlanLayout> floors = const <FloorPlanLayout>[], this.selectedFloorIndex = 0, final  Map<int, ResourceAvailability> availabilityByResourceId = const <int, ResourceAvailability>{}, this.categoryFilter, this.selectedResource, this.selectedResourceDetail, this.isLoading = false, this.isLoadingDetail = false, this.isSseConnected = false, this.sseNotice, this.errorMessage}): _floors = floors,_availabilityByResourceId = availabilityByResourceId;
  

@override final  int workspaceId;
@override final  String startTime;
@override final  String endTime;
@override@JsonKey() final  PriceType priceType;
@override@JsonKey() final  SeatsViewMode viewMode;
 final  List<FloorPlanLayout> _floors;
@override@JsonKey() List<FloorPlanLayout> get floors {
  if (_floors is EqualUnmodifiableListView) return _floors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_floors);
}

@override@JsonKey() final  int selectedFloorIndex;
 final  Map<int, ResourceAvailability> _availabilityByResourceId;
@override@JsonKey() Map<int, ResourceAvailability> get availabilityByResourceId {
  if (_availabilityByResourceId is EqualUnmodifiableMapView) return _availabilityByResourceId;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_availabilityByResourceId);
}

@override final  SeatCategory? categoryFilter;
@override final  FloorResourceNode? selectedResource;
@override final  PublicResourceDetail? selectedResourceDetail;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isLoadingDetail;
@override@JsonKey() final  bool isSseConnected;
@override final  String? sseNotice;
@override final  String? errorMessage;

/// Create a copy of SeatsSelectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SeatsSelectionStateCopyWith<_SeatsSelectionState> get copyWith => __$SeatsSelectionStateCopyWithImpl<_SeatsSelectionState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SeatsSelectionState&&(identical(other.workspaceId, workspaceId) || other.workspaceId == workspaceId)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.priceType, priceType) || other.priceType == priceType)&&(identical(other.viewMode, viewMode) || other.viewMode == viewMode)&&const DeepCollectionEquality().equals(other._floors, _floors)&&(identical(other.selectedFloorIndex, selectedFloorIndex) || other.selectedFloorIndex == selectedFloorIndex)&&const DeepCollectionEquality().equals(other._availabilityByResourceId, _availabilityByResourceId)&&(identical(other.categoryFilter, categoryFilter) || other.categoryFilter == categoryFilter)&&(identical(other.selectedResource, selectedResource) || other.selectedResource == selectedResource)&&(identical(other.selectedResourceDetail, selectedResourceDetail) || other.selectedResourceDetail == selectedResourceDetail)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingDetail, isLoadingDetail) || other.isLoadingDetail == isLoadingDetail)&&(identical(other.isSseConnected, isSseConnected) || other.isSseConnected == isSseConnected)&&(identical(other.sseNotice, sseNotice) || other.sseNotice == sseNotice)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,workspaceId,startTime,endTime,priceType,viewMode,const DeepCollectionEquality().hash(_floors),selectedFloorIndex,const DeepCollectionEquality().hash(_availabilityByResourceId),categoryFilter,selectedResource,selectedResourceDetail,isLoading,isLoadingDetail,isSseConnected,sseNotice,errorMessage);

@override
String toString() {
  return 'SeatsSelectionState(workspaceId: $workspaceId, startTime: $startTime, endTime: $endTime, priceType: $priceType, viewMode: $viewMode, floors: $floors, selectedFloorIndex: $selectedFloorIndex, availabilityByResourceId: $availabilityByResourceId, categoryFilter: $categoryFilter, selectedResource: $selectedResource, selectedResourceDetail: $selectedResourceDetail, isLoading: $isLoading, isLoadingDetail: $isLoadingDetail, isSseConnected: $isSseConnected, sseNotice: $sseNotice, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$SeatsSelectionStateCopyWith<$Res> implements $SeatsSelectionStateCopyWith<$Res> {
  factory _$SeatsSelectionStateCopyWith(_SeatsSelectionState value, $Res Function(_SeatsSelectionState) _then) = __$SeatsSelectionStateCopyWithImpl;
@override @useResult
$Res call({
 int workspaceId, String startTime, String endTime, PriceType priceType, SeatsViewMode viewMode, List<FloorPlanLayout> floors, int selectedFloorIndex, Map<int, ResourceAvailability> availabilityByResourceId, SeatCategory? categoryFilter, FloorResourceNode? selectedResource, PublicResourceDetail? selectedResourceDetail, bool isLoading, bool isLoadingDetail, bool isSseConnected, String? sseNotice, String? errorMessage
});


@override $FloorResourceNodeCopyWith<$Res>? get selectedResource;@override $PublicResourceDetailCopyWith<$Res>? get selectedResourceDetail;

}
/// @nodoc
class __$SeatsSelectionStateCopyWithImpl<$Res>
    implements _$SeatsSelectionStateCopyWith<$Res> {
  __$SeatsSelectionStateCopyWithImpl(this._self, this._then);

  final _SeatsSelectionState _self;
  final $Res Function(_SeatsSelectionState) _then;

/// Create a copy of SeatsSelectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workspaceId = null,Object? startTime = null,Object? endTime = null,Object? priceType = null,Object? viewMode = null,Object? floors = null,Object? selectedFloorIndex = null,Object? availabilityByResourceId = null,Object? categoryFilter = freezed,Object? selectedResource = freezed,Object? selectedResourceDetail = freezed,Object? isLoading = null,Object? isLoadingDetail = null,Object? isSseConnected = null,Object? sseNotice = freezed,Object? errorMessage = freezed,}) {
  return _then(_SeatsSelectionState(
workspaceId: null == workspaceId ? _self.workspaceId : workspaceId // ignore: cast_nullable_to_non_nullable
as int,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String,priceType: null == priceType ? _self.priceType : priceType // ignore: cast_nullable_to_non_nullable
as PriceType,viewMode: null == viewMode ? _self.viewMode : viewMode // ignore: cast_nullable_to_non_nullable
as SeatsViewMode,floors: null == floors ? _self._floors : floors // ignore: cast_nullable_to_non_nullable
as List<FloorPlanLayout>,selectedFloorIndex: null == selectedFloorIndex ? _self.selectedFloorIndex : selectedFloorIndex // ignore: cast_nullable_to_non_nullable
as int,availabilityByResourceId: null == availabilityByResourceId ? _self._availabilityByResourceId : availabilityByResourceId // ignore: cast_nullable_to_non_nullable
as Map<int, ResourceAvailability>,categoryFilter: freezed == categoryFilter ? _self.categoryFilter : categoryFilter // ignore: cast_nullable_to_non_nullable
as SeatCategory?,selectedResource: freezed == selectedResource ? _self.selectedResource : selectedResource // ignore: cast_nullable_to_non_nullable
as FloorResourceNode?,selectedResourceDetail: freezed == selectedResourceDetail ? _self.selectedResourceDetail : selectedResourceDetail // ignore: cast_nullable_to_non_nullable
as PublicResourceDetail?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingDetail: null == isLoadingDetail ? _self.isLoadingDetail : isLoadingDetail // ignore: cast_nullable_to_non_nullable
as bool,isSseConnected: null == isSseConnected ? _self.isSseConnected : isSseConnected // ignore: cast_nullable_to_non_nullable
as bool,sseNotice: freezed == sseNotice ? _self.sseNotice : sseNotice // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of SeatsSelectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FloorResourceNodeCopyWith<$Res>? get selectedResource {
    if (_self.selectedResource == null) {
    return null;
  }

  return $FloorResourceNodeCopyWith<$Res>(_self.selectedResource!, (value) {
    return _then(_self.copyWith(selectedResource: value));
  });
}/// Create a copy of SeatsSelectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PublicResourceDetailCopyWith<$Res>? get selectedResourceDetail {
    if (_self.selectedResourceDetail == null) {
    return null;
  }

  return $PublicResourceDetailCopyWith<$Res>(_self.selectedResourceDetail!, (value) {
    return _then(_self.copyWith(selectedResourceDetail: value));
  });
}
}

// dart format on
