// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_preferences.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CustomerPreferences {

 int? get customerId; List<String> get districts; List<int> get amenityIds; double? get budgetMin; double? get budgetMax; ResourceCategoryPreference get resourceCategory; NoiseLevelPreference? get noiseLevel; BookingPurposePreference? get purpose; String? get updatedAt;
/// Create a copy of CustomerPreferences
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerPreferencesCopyWith<CustomerPreferences> get copyWith => _$CustomerPreferencesCopyWithImpl<CustomerPreferences>(this as CustomerPreferences, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerPreferences&&(identical(other.customerId, customerId) || other.customerId == customerId)&&const DeepCollectionEquality().equals(other.districts, districts)&&const DeepCollectionEquality().equals(other.amenityIds, amenityIds)&&(identical(other.budgetMin, budgetMin) || other.budgetMin == budgetMin)&&(identical(other.budgetMax, budgetMax) || other.budgetMax == budgetMax)&&(identical(other.resourceCategory, resourceCategory) || other.resourceCategory == resourceCategory)&&(identical(other.noiseLevel, noiseLevel) || other.noiseLevel == noiseLevel)&&(identical(other.purpose, purpose) || other.purpose == purpose)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,customerId,const DeepCollectionEquality().hash(districts),const DeepCollectionEquality().hash(amenityIds),budgetMin,budgetMax,resourceCategory,noiseLevel,purpose,updatedAt);

@override
String toString() {
  return 'CustomerPreferences(customerId: $customerId, districts: $districts, amenityIds: $amenityIds, budgetMin: $budgetMin, budgetMax: $budgetMax, resourceCategory: $resourceCategory, noiseLevel: $noiseLevel, purpose: $purpose, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $CustomerPreferencesCopyWith<$Res>  {
  factory $CustomerPreferencesCopyWith(CustomerPreferences value, $Res Function(CustomerPreferences) _then) = _$CustomerPreferencesCopyWithImpl;
@useResult
$Res call({
 int? customerId, List<String> districts, List<int> amenityIds, double? budgetMin, double? budgetMax, ResourceCategoryPreference resourceCategory, NoiseLevelPreference? noiseLevel, BookingPurposePreference? purpose, String? updatedAt
});




}
/// @nodoc
class _$CustomerPreferencesCopyWithImpl<$Res>
    implements $CustomerPreferencesCopyWith<$Res> {
  _$CustomerPreferencesCopyWithImpl(this._self, this._then);

  final CustomerPreferences _self;
  final $Res Function(CustomerPreferences) _then;

/// Create a copy of CustomerPreferences
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? customerId = freezed,Object? districts = null,Object? amenityIds = null,Object? budgetMin = freezed,Object? budgetMax = freezed,Object? resourceCategory = null,Object? noiseLevel = freezed,Object? purpose = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as int?,districts: null == districts ? _self.districts : districts // ignore: cast_nullable_to_non_nullable
as List<String>,amenityIds: null == amenityIds ? _self.amenityIds : amenityIds // ignore: cast_nullable_to_non_nullable
as List<int>,budgetMin: freezed == budgetMin ? _self.budgetMin : budgetMin // ignore: cast_nullable_to_non_nullable
as double?,budgetMax: freezed == budgetMax ? _self.budgetMax : budgetMax // ignore: cast_nullable_to_non_nullable
as double?,resourceCategory: null == resourceCategory ? _self.resourceCategory : resourceCategory // ignore: cast_nullable_to_non_nullable
as ResourceCategoryPreference,noiseLevel: freezed == noiseLevel ? _self.noiseLevel : noiseLevel // ignore: cast_nullable_to_non_nullable
as NoiseLevelPreference?,purpose: freezed == purpose ? _self.purpose : purpose // ignore: cast_nullable_to_non_nullable
as BookingPurposePreference?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomerPreferences].
extension CustomerPreferencesPatterns on CustomerPreferences {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerPreferences value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerPreferences() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerPreferences value)  $default,){
final _that = this;
switch (_that) {
case _CustomerPreferences():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerPreferences value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerPreferences() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? customerId,  List<String> districts,  List<int> amenityIds,  double? budgetMin,  double? budgetMax,  ResourceCategoryPreference resourceCategory,  NoiseLevelPreference? noiseLevel,  BookingPurposePreference? purpose,  String? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerPreferences() when $default != null:
return $default(_that.customerId,_that.districts,_that.amenityIds,_that.budgetMin,_that.budgetMax,_that.resourceCategory,_that.noiseLevel,_that.purpose,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? customerId,  List<String> districts,  List<int> amenityIds,  double? budgetMin,  double? budgetMax,  ResourceCategoryPreference resourceCategory,  NoiseLevelPreference? noiseLevel,  BookingPurposePreference? purpose,  String? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _CustomerPreferences():
return $default(_that.customerId,_that.districts,_that.amenityIds,_that.budgetMin,_that.budgetMax,_that.resourceCategory,_that.noiseLevel,_that.purpose,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? customerId,  List<String> districts,  List<int> amenityIds,  double? budgetMin,  double? budgetMax,  ResourceCategoryPreference resourceCategory,  NoiseLevelPreference? noiseLevel,  BookingPurposePreference? purpose,  String? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _CustomerPreferences() when $default != null:
return $default(_that.customerId,_that.districts,_that.amenityIds,_that.budgetMin,_that.budgetMax,_that.resourceCategory,_that.noiseLevel,_that.purpose,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _CustomerPreferences extends CustomerPreferences {
  const _CustomerPreferences({this.customerId, final  List<String> districts = const <String>[], final  List<int> amenityIds = const <int>[], this.budgetMin, this.budgetMax, this.resourceCategory = ResourceCategoryPreference.any, this.noiseLevel, this.purpose, this.updatedAt}): _districts = districts,_amenityIds = amenityIds,super._();
  

@override final  int? customerId;
 final  List<String> _districts;
@override@JsonKey() List<String> get districts {
  if (_districts is EqualUnmodifiableListView) return _districts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_districts);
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
@override final  String? updatedAt;

/// Create a copy of CustomerPreferences
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerPreferencesCopyWith<_CustomerPreferences> get copyWith => __$CustomerPreferencesCopyWithImpl<_CustomerPreferences>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerPreferences&&(identical(other.customerId, customerId) || other.customerId == customerId)&&const DeepCollectionEquality().equals(other._districts, _districts)&&const DeepCollectionEquality().equals(other._amenityIds, _amenityIds)&&(identical(other.budgetMin, budgetMin) || other.budgetMin == budgetMin)&&(identical(other.budgetMax, budgetMax) || other.budgetMax == budgetMax)&&(identical(other.resourceCategory, resourceCategory) || other.resourceCategory == resourceCategory)&&(identical(other.noiseLevel, noiseLevel) || other.noiseLevel == noiseLevel)&&(identical(other.purpose, purpose) || other.purpose == purpose)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,customerId,const DeepCollectionEquality().hash(_districts),const DeepCollectionEquality().hash(_amenityIds),budgetMin,budgetMax,resourceCategory,noiseLevel,purpose,updatedAt);

@override
String toString() {
  return 'CustomerPreferences(customerId: $customerId, districts: $districts, amenityIds: $amenityIds, budgetMin: $budgetMin, budgetMax: $budgetMax, resourceCategory: $resourceCategory, noiseLevel: $noiseLevel, purpose: $purpose, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$CustomerPreferencesCopyWith<$Res> implements $CustomerPreferencesCopyWith<$Res> {
  factory _$CustomerPreferencesCopyWith(_CustomerPreferences value, $Res Function(_CustomerPreferences) _then) = __$CustomerPreferencesCopyWithImpl;
@override @useResult
$Res call({
 int? customerId, List<String> districts, List<int> amenityIds, double? budgetMin, double? budgetMax, ResourceCategoryPreference resourceCategory, NoiseLevelPreference? noiseLevel, BookingPurposePreference? purpose, String? updatedAt
});




}
/// @nodoc
class __$CustomerPreferencesCopyWithImpl<$Res>
    implements _$CustomerPreferencesCopyWith<$Res> {
  __$CustomerPreferencesCopyWithImpl(this._self, this._then);

  final _CustomerPreferences _self;
  final $Res Function(_CustomerPreferences) _then;

/// Create a copy of CustomerPreferences
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? customerId = freezed,Object? districts = null,Object? amenityIds = null,Object? budgetMin = freezed,Object? budgetMax = freezed,Object? resourceCategory = null,Object? noiseLevel = freezed,Object? purpose = freezed,Object? updatedAt = freezed,}) {
  return _then(_CustomerPreferences(
customerId: freezed == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as int?,districts: null == districts ? _self._districts : districts // ignore: cast_nullable_to_non_nullable
as List<String>,amenityIds: null == amenityIds ? _self._amenityIds : amenityIds // ignore: cast_nullable_to_non_nullable
as List<int>,budgetMin: freezed == budgetMin ? _self.budgetMin : budgetMin // ignore: cast_nullable_to_non_nullable
as double?,budgetMax: freezed == budgetMax ? _self.budgetMax : budgetMax // ignore: cast_nullable_to_non_nullable
as double?,resourceCategory: null == resourceCategory ? _self.resourceCategory : resourceCategory // ignore: cast_nullable_to_non_nullable
as ResourceCategoryPreference,noiseLevel: freezed == noiseLevel ? _self.noiseLevel : noiseLevel // ignore: cast_nullable_to_non_nullable
as NoiseLevelPreference?,purpose: freezed == purpose ? _self.purpose : purpose // ignore: cast_nullable_to_non_nullable
as BookingPurposePreference?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
