// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'preferences_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PreferencesState {

 CustomerPreferences? get loaded; List<String> get selectedDistricts; List<int> get amenityIds; double? get budgetMin; double? get budgetMax; ResourceCategoryPreference get resourceCategory; NoiseLevelPreference? get noiseLevel; BookingPurposePreference? get purpose; bool get isLoading; bool get isSaving; String? get successMessage; String? get errorMessage;
/// Create a copy of PreferencesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PreferencesStateCopyWith<PreferencesState> get copyWith => _$PreferencesStateCopyWithImpl<PreferencesState>(this as PreferencesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PreferencesState&&(identical(other.loaded, loaded) || other.loaded == loaded)&&const DeepCollectionEquality().equals(other.selectedDistricts, selectedDistricts)&&const DeepCollectionEquality().equals(other.amenityIds, amenityIds)&&(identical(other.budgetMin, budgetMin) || other.budgetMin == budgetMin)&&(identical(other.budgetMax, budgetMax) || other.budgetMax == budgetMax)&&(identical(other.resourceCategory, resourceCategory) || other.resourceCategory == resourceCategory)&&(identical(other.noiseLevel, noiseLevel) || other.noiseLevel == noiseLevel)&&(identical(other.purpose, purpose) || other.purpose == purpose)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,loaded,const DeepCollectionEquality().hash(selectedDistricts),const DeepCollectionEquality().hash(amenityIds),budgetMin,budgetMax,resourceCategory,noiseLevel,purpose,isLoading,isSaving,successMessage,errorMessage);

@override
String toString() {
  return 'PreferencesState(loaded: $loaded, selectedDistricts: $selectedDistricts, amenityIds: $amenityIds, budgetMin: $budgetMin, budgetMax: $budgetMax, resourceCategory: $resourceCategory, noiseLevel: $noiseLevel, purpose: $purpose, isLoading: $isLoading, isSaving: $isSaving, successMessage: $successMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $PreferencesStateCopyWith<$Res>  {
  factory $PreferencesStateCopyWith(PreferencesState value, $Res Function(PreferencesState) _then) = _$PreferencesStateCopyWithImpl;
@useResult
$Res call({
 CustomerPreferences? loaded, List<String> selectedDistricts, List<int> amenityIds, double? budgetMin, double? budgetMax, ResourceCategoryPreference resourceCategory, NoiseLevelPreference? noiseLevel, BookingPurposePreference? purpose, bool isLoading, bool isSaving, String? successMessage, String? errorMessage
});


$CustomerPreferencesCopyWith<$Res>? get loaded;

}
/// @nodoc
class _$PreferencesStateCopyWithImpl<$Res>
    implements $PreferencesStateCopyWith<$Res> {
  _$PreferencesStateCopyWithImpl(this._self, this._then);

  final PreferencesState _self;
  final $Res Function(PreferencesState) _then;

/// Create a copy of PreferencesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loaded = freezed,Object? selectedDistricts = null,Object? amenityIds = null,Object? budgetMin = freezed,Object? budgetMax = freezed,Object? resourceCategory = null,Object? noiseLevel = freezed,Object? purpose = freezed,Object? isLoading = null,Object? isSaving = null,Object? successMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
loaded: freezed == loaded ? _self.loaded : loaded // ignore: cast_nullable_to_non_nullable
as CustomerPreferences?,selectedDistricts: null == selectedDistricts ? _self.selectedDistricts : selectedDistricts // ignore: cast_nullable_to_non_nullable
as List<String>,amenityIds: null == amenityIds ? _self.amenityIds : amenityIds // ignore: cast_nullable_to_non_nullable
as List<int>,budgetMin: freezed == budgetMin ? _self.budgetMin : budgetMin // ignore: cast_nullable_to_non_nullable
as double?,budgetMax: freezed == budgetMax ? _self.budgetMax : budgetMax // ignore: cast_nullable_to_non_nullable
as double?,resourceCategory: null == resourceCategory ? _self.resourceCategory : resourceCategory // ignore: cast_nullable_to_non_nullable
as ResourceCategoryPreference,noiseLevel: freezed == noiseLevel ? _self.noiseLevel : noiseLevel // ignore: cast_nullable_to_non_nullable
as NoiseLevelPreference?,purpose: freezed == purpose ? _self.purpose : purpose // ignore: cast_nullable_to_non_nullable
as BookingPurposePreference?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of PreferencesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomerPreferencesCopyWith<$Res>? get loaded {
    if (_self.loaded == null) {
    return null;
  }

  return $CustomerPreferencesCopyWith<$Res>(_self.loaded!, (value) {
    return _then(_self.copyWith(loaded: value));
  });
}
}


/// Adds pattern-matching-related methods to [PreferencesState].
extension PreferencesStatePatterns on PreferencesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PreferencesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PreferencesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PreferencesState value)  $default,){
final _that = this;
switch (_that) {
case _PreferencesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PreferencesState value)?  $default,){
final _that = this;
switch (_that) {
case _PreferencesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CustomerPreferences? loaded,  List<String> selectedDistricts,  List<int> amenityIds,  double? budgetMin,  double? budgetMax,  ResourceCategoryPreference resourceCategory,  NoiseLevelPreference? noiseLevel,  BookingPurposePreference? purpose,  bool isLoading,  bool isSaving,  String? successMessage,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PreferencesState() when $default != null:
return $default(_that.loaded,_that.selectedDistricts,_that.amenityIds,_that.budgetMin,_that.budgetMax,_that.resourceCategory,_that.noiseLevel,_that.purpose,_that.isLoading,_that.isSaving,_that.successMessage,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CustomerPreferences? loaded,  List<String> selectedDistricts,  List<int> amenityIds,  double? budgetMin,  double? budgetMax,  ResourceCategoryPreference resourceCategory,  NoiseLevelPreference? noiseLevel,  BookingPurposePreference? purpose,  bool isLoading,  bool isSaving,  String? successMessage,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _PreferencesState():
return $default(_that.loaded,_that.selectedDistricts,_that.amenityIds,_that.budgetMin,_that.budgetMax,_that.resourceCategory,_that.noiseLevel,_that.purpose,_that.isLoading,_that.isSaving,_that.successMessage,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CustomerPreferences? loaded,  List<String> selectedDistricts,  List<int> amenityIds,  double? budgetMin,  double? budgetMax,  ResourceCategoryPreference resourceCategory,  NoiseLevelPreference? noiseLevel,  BookingPurposePreference? purpose,  bool isLoading,  bool isSaving,  String? successMessage,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _PreferencesState() when $default != null:
return $default(_that.loaded,_that.selectedDistricts,_that.amenityIds,_that.budgetMin,_that.budgetMax,_that.resourceCategory,_that.noiseLevel,_that.purpose,_that.isLoading,_that.isSaving,_that.successMessage,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _PreferencesState implements PreferencesState {
  const _PreferencesState({this.loaded, final  List<String> selectedDistricts = const <String>[], final  List<int> amenityIds = const <int>[], this.budgetMin, this.budgetMax, this.resourceCategory = ResourceCategoryPreference.any, this.noiseLevel, this.purpose, this.isLoading = false, this.isSaving = false, this.successMessage, this.errorMessage}): _selectedDistricts = selectedDistricts,_amenityIds = amenityIds;
  

@override final  CustomerPreferences? loaded;
 final  List<String> _selectedDistricts;
@override@JsonKey() List<String> get selectedDistricts {
  if (_selectedDistricts is EqualUnmodifiableListView) return _selectedDistricts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_selectedDistricts);
}

 final  List<int> _amenityIds;
@override@JsonKey() List<int> get amenityIds {
  if (_amenityIds is EqualUnmodifiableListView) return _amenityIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_amenityIds);
}

@override final  double? budgetMin;
@override final  double? budgetMax;
@override@JsonKey() final  ResourceCategoryPreference resourceCategory;
@override final  NoiseLevelPreference? noiseLevel;
@override final  BookingPurposePreference? purpose;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isSaving;
@override final  String? successMessage;
@override final  String? errorMessage;

/// Create a copy of PreferencesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PreferencesStateCopyWith<_PreferencesState> get copyWith => __$PreferencesStateCopyWithImpl<_PreferencesState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PreferencesState&&(identical(other.loaded, loaded) || other.loaded == loaded)&&const DeepCollectionEquality().equals(other._selectedDistricts, _selectedDistricts)&&const DeepCollectionEquality().equals(other._amenityIds, _amenityIds)&&(identical(other.budgetMin, budgetMin) || other.budgetMin == budgetMin)&&(identical(other.budgetMax, budgetMax) || other.budgetMax == budgetMax)&&(identical(other.resourceCategory, resourceCategory) || other.resourceCategory == resourceCategory)&&(identical(other.noiseLevel, noiseLevel) || other.noiseLevel == noiseLevel)&&(identical(other.purpose, purpose) || other.purpose == purpose)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,loaded,const DeepCollectionEquality().hash(_selectedDistricts),const DeepCollectionEquality().hash(_amenityIds),budgetMin,budgetMax,resourceCategory,noiseLevel,purpose,isLoading,isSaving,successMessage,errorMessage);

@override
String toString() {
  return 'PreferencesState(loaded: $loaded, selectedDistricts: $selectedDistricts, amenityIds: $amenityIds, budgetMin: $budgetMin, budgetMax: $budgetMax, resourceCategory: $resourceCategory, noiseLevel: $noiseLevel, purpose: $purpose, isLoading: $isLoading, isSaving: $isSaving, successMessage: $successMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$PreferencesStateCopyWith<$Res> implements $PreferencesStateCopyWith<$Res> {
  factory _$PreferencesStateCopyWith(_PreferencesState value, $Res Function(_PreferencesState) _then) = __$PreferencesStateCopyWithImpl;
@override @useResult
$Res call({
 CustomerPreferences? loaded, List<String> selectedDistricts, List<int> amenityIds, double? budgetMin, double? budgetMax, ResourceCategoryPreference resourceCategory, NoiseLevelPreference? noiseLevel, BookingPurposePreference? purpose, bool isLoading, bool isSaving, String? successMessage, String? errorMessage
});


@override $CustomerPreferencesCopyWith<$Res>? get loaded;

}
/// @nodoc
class __$PreferencesStateCopyWithImpl<$Res>
    implements _$PreferencesStateCopyWith<$Res> {
  __$PreferencesStateCopyWithImpl(this._self, this._then);

  final _PreferencesState _self;
  final $Res Function(_PreferencesState) _then;

/// Create a copy of PreferencesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loaded = freezed,Object? selectedDistricts = null,Object? amenityIds = null,Object? budgetMin = freezed,Object? budgetMax = freezed,Object? resourceCategory = null,Object? noiseLevel = freezed,Object? purpose = freezed,Object? isLoading = null,Object? isSaving = null,Object? successMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_PreferencesState(
loaded: freezed == loaded ? _self.loaded : loaded // ignore: cast_nullable_to_non_nullable
as CustomerPreferences?,selectedDistricts: null == selectedDistricts ? _self._selectedDistricts : selectedDistricts // ignore: cast_nullable_to_non_nullable
as List<String>,amenityIds: null == amenityIds ? _self._amenityIds : amenityIds // ignore: cast_nullable_to_non_nullable
as List<int>,budgetMin: freezed == budgetMin ? _self.budgetMin : budgetMin // ignore: cast_nullable_to_non_nullable
as double?,budgetMax: freezed == budgetMax ? _self.budgetMax : budgetMax // ignore: cast_nullable_to_non_nullable
as double?,resourceCategory: null == resourceCategory ? _self.resourceCategory : resourceCategory // ignore: cast_nullable_to_non_nullable
as ResourceCategoryPreference,noiseLevel: freezed == noiseLevel ? _self.noiseLevel : noiseLevel // ignore: cast_nullable_to_non_nullable
as NoiseLevelPreference?,purpose: freezed == purpose ? _self.purpose : purpose // ignore: cast_nullable_to_non_nullable
as BookingPurposePreference?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of PreferencesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomerPreferencesCopyWith<$Res>? get loaded {
    if (_self.loaded == null) {
    return null;
  }

  return $CustomerPreferencesCopyWith<$Res>(_self.loaded!, (value) {
    return _then(_self.copyWith(loaded: value));
  });
}
}

// dart format on
