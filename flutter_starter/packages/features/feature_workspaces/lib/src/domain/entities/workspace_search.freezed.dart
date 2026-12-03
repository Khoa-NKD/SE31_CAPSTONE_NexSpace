// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workspace_search.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GeoPoint {

 double get lat; double get lng;
/// Create a copy of GeoPoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GeoPointCopyWith<GeoPoint> get copyWith => _$GeoPointCopyWithImpl<GeoPoint>(this as GeoPoint, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GeoPoint&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng));
}


@override
int get hashCode => Object.hash(runtimeType,lat,lng);

@override
String toString() {
  return 'GeoPoint(lat: $lat, lng: $lng)';
}


}

/// @nodoc
abstract mixin class $GeoPointCopyWith<$Res>  {
  factory $GeoPointCopyWith(GeoPoint value, $Res Function(GeoPoint) _then) = _$GeoPointCopyWithImpl;
@useResult
$Res call({
 double lat, double lng
});




}
/// @nodoc
class _$GeoPointCopyWithImpl<$Res>
    implements $GeoPointCopyWith<$Res> {
  _$GeoPointCopyWithImpl(this._self, this._then);

  final GeoPoint _self;
  final $Res Function(GeoPoint) _then;

/// Create a copy of GeoPoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lat = null,Object? lng = null,}) {
  return _then(_self.copyWith(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [GeoPoint].
extension GeoPointPatterns on GeoPoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GeoPoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GeoPoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GeoPoint value)  $default,){
final _that = this;
switch (_that) {
case _GeoPoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GeoPoint value)?  $default,){
final _that = this;
switch (_that) {
case _GeoPoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double lat,  double lng)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GeoPoint() when $default != null:
return $default(_that.lat,_that.lng);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double lat,  double lng)  $default,) {final _that = this;
switch (_that) {
case _GeoPoint():
return $default(_that.lat,_that.lng);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double lat,  double lng)?  $default,) {final _that = this;
switch (_that) {
case _GeoPoint() when $default != null:
return $default(_that.lat,_that.lng);case _:
  return null;

}
}

}

/// @nodoc


class _GeoPoint implements GeoPoint {
  const _GeoPoint({required this.lat, required this.lng});
  

@override final  double lat;
@override final  double lng;

/// Create a copy of GeoPoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GeoPointCopyWith<_GeoPoint> get copyWith => __$GeoPointCopyWithImpl<_GeoPoint>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GeoPoint&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng));
}


@override
int get hashCode => Object.hash(runtimeType,lat,lng);

@override
String toString() {
  return 'GeoPoint(lat: $lat, lng: $lng)';
}


}

/// @nodoc
abstract mixin class _$GeoPointCopyWith<$Res> implements $GeoPointCopyWith<$Res> {
  factory _$GeoPointCopyWith(_GeoPoint value, $Res Function(_GeoPoint) _then) = __$GeoPointCopyWithImpl;
@override @useResult
$Res call({
 double lat, double lng
});




}
/// @nodoc
class __$GeoPointCopyWithImpl<$Res>
    implements _$GeoPointCopyWith<$Res> {
  __$GeoPointCopyWithImpl(this._self, this._then);

  final _GeoPoint _self;
  final $Res Function(_GeoPoint) _then;

/// Create a copy of GeoPoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lat = null,Object? lng = null,}) {
  return _then(_GeoPoint(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$WorkspaceSearchFilter {

 String? get search; WorkspaceCategory? get category; String? get city; String? get district; double? get minPrice; double? get maxPrice; List<int> get amenityIds; List<ResourceCategoryType> get resourceCategories; double? get minRating; String? get startTime; String? get endTime; double? get lat; double? get lng; double get radiusKm; bool get nearbyOnly; String? get sortBy; String get sortDir; int get page; int get size;
/// Create a copy of WorkspaceSearchFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceSearchFilterCopyWith<WorkspaceSearchFilter> get copyWith => _$WorkspaceSearchFilterCopyWithImpl<WorkspaceSearchFilter>(this as WorkspaceSearchFilter, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceSearchFilter&&(identical(other.search, search) || other.search == search)&&(identical(other.category, category) || other.category == category)&&(identical(other.city, city) || other.city == city)&&(identical(other.district, district) || other.district == district)&&(identical(other.minPrice, minPrice) || other.minPrice == minPrice)&&(identical(other.maxPrice, maxPrice) || other.maxPrice == maxPrice)&&const DeepCollectionEquality().equals(other.amenityIds, amenityIds)&&const DeepCollectionEquality().equals(other.resourceCategories, resourceCategories)&&(identical(other.minRating, minRating) || other.minRating == minRating)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng)&&(identical(other.radiusKm, radiusKm) || other.radiusKm == radiusKm)&&(identical(other.nearbyOnly, nearbyOnly) || other.nearbyOnly == nearbyOnly)&&(identical(other.sortBy, sortBy) || other.sortBy == sortBy)&&(identical(other.sortDir, sortDir) || other.sortDir == sortDir)&&(identical(other.page, page) || other.page == page)&&(identical(other.size, size) || other.size == size));
}


@override
int get hashCode => Object.hashAll([runtimeType,search,category,city,district,minPrice,maxPrice,const DeepCollectionEquality().hash(amenityIds),const DeepCollectionEquality().hash(resourceCategories),minRating,startTime,endTime,lat,lng,radiusKm,nearbyOnly,sortBy,sortDir,page,size]);

@override
String toString() {
  return 'WorkspaceSearchFilter(search: $search, category: $category, city: $city, district: $district, minPrice: $minPrice, maxPrice: $maxPrice, amenityIds: $amenityIds, resourceCategories: $resourceCategories, minRating: $minRating, startTime: $startTime, endTime: $endTime, lat: $lat, lng: $lng, radiusKm: $radiusKm, nearbyOnly: $nearbyOnly, sortBy: $sortBy, sortDir: $sortDir, page: $page, size: $size)';
}


}

/// @nodoc
abstract mixin class $WorkspaceSearchFilterCopyWith<$Res>  {
  factory $WorkspaceSearchFilterCopyWith(WorkspaceSearchFilter value, $Res Function(WorkspaceSearchFilter) _then) = _$WorkspaceSearchFilterCopyWithImpl;
@useResult
$Res call({
 String? search, WorkspaceCategory? category, String? city, String? district, double? minPrice, double? maxPrice, List<int> amenityIds, List<ResourceCategoryType> resourceCategories, double? minRating, String? startTime, String? endTime, double? lat, double? lng, double radiusKm, bool nearbyOnly, String? sortBy, String sortDir, int page, int size
});




}
/// @nodoc
class _$WorkspaceSearchFilterCopyWithImpl<$Res>
    implements $WorkspaceSearchFilterCopyWith<$Res> {
  _$WorkspaceSearchFilterCopyWithImpl(this._self, this._then);

  final WorkspaceSearchFilter _self;
  final $Res Function(WorkspaceSearchFilter) _then;

/// Create a copy of WorkspaceSearchFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? search = freezed,Object? category = freezed,Object? city = freezed,Object? district = freezed,Object? minPrice = freezed,Object? maxPrice = freezed,Object? amenityIds = null,Object? resourceCategories = null,Object? minRating = freezed,Object? startTime = freezed,Object? endTime = freezed,Object? lat = freezed,Object? lng = freezed,Object? radiusKm = null,Object? nearbyOnly = null,Object? sortBy = freezed,Object? sortDir = null,Object? page = null,Object? size = null,}) {
  return _then(_self.copyWith(
search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as WorkspaceCategory?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,minPrice: freezed == minPrice ? _self.minPrice : minPrice // ignore: cast_nullable_to_non_nullable
as double?,maxPrice: freezed == maxPrice ? _self.maxPrice : maxPrice // ignore: cast_nullable_to_non_nullable
as double?,amenityIds: null == amenityIds ? _self.amenityIds : amenityIds // ignore: cast_nullable_to_non_nullable
as List<int>,resourceCategories: null == resourceCategories ? _self.resourceCategories : resourceCategories // ignore: cast_nullable_to_non_nullable
as List<ResourceCategoryType>,minRating: freezed == minRating ? _self.minRating : minRating // ignore: cast_nullable_to_non_nullable
as double?,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String?,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lng: freezed == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double?,radiusKm: null == radiusKm ? _self.radiusKm : radiusKm // ignore: cast_nullable_to_non_nullable
as double,nearbyOnly: null == nearbyOnly ? _self.nearbyOnly : nearbyOnly // ignore: cast_nullable_to_non_nullable
as bool,sortBy: freezed == sortBy ? _self.sortBy : sortBy // ignore: cast_nullable_to_non_nullable
as String?,sortDir: null == sortDir ? _self.sortDir : sortDir // ignore: cast_nullable_to_non_nullable
as String,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkspaceSearchFilter].
extension WorkspaceSearchFilterPatterns on WorkspaceSearchFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceSearchFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceSearchFilter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceSearchFilter value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceSearchFilter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceSearchFilter value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceSearchFilter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? search,  WorkspaceCategory? category,  String? city,  String? district,  double? minPrice,  double? maxPrice,  List<int> amenityIds,  List<ResourceCategoryType> resourceCategories,  double? minRating,  String? startTime,  String? endTime,  double? lat,  double? lng,  double radiusKm,  bool nearbyOnly,  String? sortBy,  String sortDir,  int page,  int size)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceSearchFilter() when $default != null:
return $default(_that.search,_that.category,_that.city,_that.district,_that.minPrice,_that.maxPrice,_that.amenityIds,_that.resourceCategories,_that.minRating,_that.startTime,_that.endTime,_that.lat,_that.lng,_that.radiusKm,_that.nearbyOnly,_that.sortBy,_that.sortDir,_that.page,_that.size);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? search,  WorkspaceCategory? category,  String? city,  String? district,  double? minPrice,  double? maxPrice,  List<int> amenityIds,  List<ResourceCategoryType> resourceCategories,  double? minRating,  String? startTime,  String? endTime,  double? lat,  double? lng,  double radiusKm,  bool nearbyOnly,  String? sortBy,  String sortDir,  int page,  int size)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceSearchFilter():
return $default(_that.search,_that.category,_that.city,_that.district,_that.minPrice,_that.maxPrice,_that.amenityIds,_that.resourceCategories,_that.minRating,_that.startTime,_that.endTime,_that.lat,_that.lng,_that.radiusKm,_that.nearbyOnly,_that.sortBy,_that.sortDir,_that.page,_that.size);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? search,  WorkspaceCategory? category,  String? city,  String? district,  double? minPrice,  double? maxPrice,  List<int> amenityIds,  List<ResourceCategoryType> resourceCategories,  double? minRating,  String? startTime,  String? endTime,  double? lat,  double? lng,  double radiusKm,  bool nearbyOnly,  String? sortBy,  String sortDir,  int page,  int size)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceSearchFilter() when $default != null:
return $default(_that.search,_that.category,_that.city,_that.district,_that.minPrice,_that.maxPrice,_that.amenityIds,_that.resourceCategories,_that.minRating,_that.startTime,_that.endTime,_that.lat,_that.lng,_that.radiusKm,_that.nearbyOnly,_that.sortBy,_that.sortDir,_that.page,_that.size);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceSearchFilter implements WorkspaceSearchFilter {
  const _WorkspaceSearchFilter({this.search, this.category, this.city, this.district, this.minPrice, this.maxPrice, final  List<int> amenityIds = const <int>[], final  List<ResourceCategoryType> resourceCategories = const <ResourceCategoryType>[], this.minRating, this.startTime, this.endTime, this.lat, this.lng, this.radiusKm = 10.0, this.nearbyOnly = false, this.sortBy, this.sortDir = 'desc', this.page = 1, this.size = 12}): _amenityIds = amenityIds,_resourceCategories = resourceCategories;
  

@override final  String? search;
@override final  WorkspaceCategory? category;
@override final  String? city;
@override final  String? district;
@override final  double? minPrice;
@override final  double? maxPrice;
 final  List<int> _amenityIds;
@override@JsonKey() List<int> get amenityIds {
  if (_amenityIds is EqualUnmodifiableListView) return _amenityIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_amenityIds);
}

 final  List<ResourceCategoryType> _resourceCategories;
@override@JsonKey() List<ResourceCategoryType> get resourceCategories {
  if (_resourceCategories is EqualUnmodifiableListView) return _resourceCategories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_resourceCategories);
}

@override final  double? minRating;
@override final  String? startTime;
@override final  String? endTime;
@override final  double? lat;
@override final  double? lng;
@override@JsonKey() final  double radiusKm;
@override@JsonKey() final  bool nearbyOnly;
@override final  String? sortBy;
@override@JsonKey() final  String sortDir;
@override@JsonKey() final  int page;
@override@JsonKey() final  int size;

/// Create a copy of WorkspaceSearchFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceSearchFilterCopyWith<_WorkspaceSearchFilter> get copyWith => __$WorkspaceSearchFilterCopyWithImpl<_WorkspaceSearchFilter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceSearchFilter&&(identical(other.search, search) || other.search == search)&&(identical(other.category, category) || other.category == category)&&(identical(other.city, city) || other.city == city)&&(identical(other.district, district) || other.district == district)&&(identical(other.minPrice, minPrice) || other.minPrice == minPrice)&&(identical(other.maxPrice, maxPrice) || other.maxPrice == maxPrice)&&const DeepCollectionEquality().equals(other._amenityIds, _amenityIds)&&const DeepCollectionEquality().equals(other._resourceCategories, _resourceCategories)&&(identical(other.minRating, minRating) || other.minRating == minRating)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng)&&(identical(other.radiusKm, radiusKm) || other.radiusKm == radiusKm)&&(identical(other.nearbyOnly, nearbyOnly) || other.nearbyOnly == nearbyOnly)&&(identical(other.sortBy, sortBy) || other.sortBy == sortBy)&&(identical(other.sortDir, sortDir) || other.sortDir == sortDir)&&(identical(other.page, page) || other.page == page)&&(identical(other.size, size) || other.size == size));
}


@override
int get hashCode => Object.hashAll([runtimeType,search,category,city,district,minPrice,maxPrice,const DeepCollectionEquality().hash(_amenityIds),const DeepCollectionEquality().hash(_resourceCategories),minRating,startTime,endTime,lat,lng,radiusKm,nearbyOnly,sortBy,sortDir,page,size]);

@override
String toString() {
  return 'WorkspaceSearchFilter(search: $search, category: $category, city: $city, district: $district, minPrice: $minPrice, maxPrice: $maxPrice, amenityIds: $amenityIds, resourceCategories: $resourceCategories, minRating: $minRating, startTime: $startTime, endTime: $endTime, lat: $lat, lng: $lng, radiusKm: $radiusKm, nearbyOnly: $nearbyOnly, sortBy: $sortBy, sortDir: $sortDir, page: $page, size: $size)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceSearchFilterCopyWith<$Res> implements $WorkspaceSearchFilterCopyWith<$Res> {
  factory _$WorkspaceSearchFilterCopyWith(_WorkspaceSearchFilter value, $Res Function(_WorkspaceSearchFilter) _then) = __$WorkspaceSearchFilterCopyWithImpl;
@override @useResult
$Res call({
 String? search, WorkspaceCategory? category, String? city, String? district, double? minPrice, double? maxPrice, List<int> amenityIds, List<ResourceCategoryType> resourceCategories, double? minRating, String? startTime, String? endTime, double? lat, double? lng, double radiusKm, bool nearbyOnly, String? sortBy, String sortDir, int page, int size
});




}
/// @nodoc
class __$WorkspaceSearchFilterCopyWithImpl<$Res>
    implements _$WorkspaceSearchFilterCopyWith<$Res> {
  __$WorkspaceSearchFilterCopyWithImpl(this._self, this._then);

  final _WorkspaceSearchFilter _self;
  final $Res Function(_WorkspaceSearchFilter) _then;

/// Create a copy of WorkspaceSearchFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? search = freezed,Object? category = freezed,Object? city = freezed,Object? district = freezed,Object? minPrice = freezed,Object? maxPrice = freezed,Object? amenityIds = null,Object? resourceCategories = null,Object? minRating = freezed,Object? startTime = freezed,Object? endTime = freezed,Object? lat = freezed,Object? lng = freezed,Object? radiusKm = null,Object? nearbyOnly = null,Object? sortBy = freezed,Object? sortDir = null,Object? page = null,Object? size = null,}) {
  return _then(_WorkspaceSearchFilter(
search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as WorkspaceCategory?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,minPrice: freezed == minPrice ? _self.minPrice : minPrice // ignore: cast_nullable_to_non_nullable
as double?,maxPrice: freezed == maxPrice ? _self.maxPrice : maxPrice // ignore: cast_nullable_to_non_nullable
as double?,amenityIds: null == amenityIds ? _self._amenityIds : amenityIds // ignore: cast_nullable_to_non_nullable
as List<int>,resourceCategories: null == resourceCategories ? _self._resourceCategories : resourceCategories // ignore: cast_nullable_to_non_nullable
as List<ResourceCategoryType>,minRating: freezed == minRating ? _self.minRating : minRating // ignore: cast_nullable_to_non_nullable
as double?,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String?,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lng: freezed == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double?,radiusKm: null == radiusKm ? _self.radiusKm : radiusKm // ignore: cast_nullable_to_non_nullable
as double,nearbyOnly: null == nearbyOnly ? _self.nearbyOnly : nearbyOnly // ignore: cast_nullable_to_non_nullable
as bool,sortBy: freezed == sortBy ? _self.sortBy : sortBy // ignore: cast_nullable_to_non_nullable
as String?,sortDir: null == sortDir ? _self.sortDir : sortDir // ignore: cast_nullable_to_non_nullable
as String,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$WorkspacePage {

 List<WorkspaceSummary> get items; int get page; int get size; int get totalElements; int get totalPages; bool get hasNext;
/// Create a copy of WorkspacePage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspacePageCopyWith<WorkspacePage> get copyWith => _$WorkspacePageCopyWithImpl<WorkspacePage>(this as WorkspacePage, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspacePage&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.page, page) || other.page == page)&&(identical(other.size, size) || other.size == size)&&(identical(other.totalElements, totalElements) || other.totalElements == totalElements)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),page,size,totalElements,totalPages,hasNext);

@override
String toString() {
  return 'WorkspacePage(items: $items, page: $page, size: $size, totalElements: $totalElements, totalPages: $totalPages, hasNext: $hasNext)';
}


}

/// @nodoc
abstract mixin class $WorkspacePageCopyWith<$Res>  {
  factory $WorkspacePageCopyWith(WorkspacePage value, $Res Function(WorkspacePage) _then) = _$WorkspacePageCopyWithImpl;
@useResult
$Res call({
 List<WorkspaceSummary> items, int page, int size, int totalElements, int totalPages, bool hasNext
});




}
/// @nodoc
class _$WorkspacePageCopyWithImpl<$Res>
    implements $WorkspacePageCopyWith<$Res> {
  _$WorkspacePageCopyWithImpl(this._self, this._then);

  final WorkspacePage _self;
  final $Res Function(WorkspacePage) _then;

/// Create a copy of WorkspacePage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? page = null,Object? size = null,Object? totalElements = null,Object? totalPages = null,Object? hasNext = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<WorkspaceSummary>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,totalElements: null == totalElements ? _self.totalElements : totalElements // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkspacePage].
extension WorkspacePagePatterns on WorkspacePage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspacePage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspacePage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspacePage value)  $default,){
final _that = this;
switch (_that) {
case _WorkspacePage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspacePage value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspacePage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WorkspaceSummary> items,  int page,  int size,  int totalElements,  int totalPages,  bool hasNext)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspacePage() when $default != null:
return $default(_that.items,_that.page,_that.size,_that.totalElements,_that.totalPages,_that.hasNext);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WorkspaceSummary> items,  int page,  int size,  int totalElements,  int totalPages,  bool hasNext)  $default,) {final _that = this;
switch (_that) {
case _WorkspacePage():
return $default(_that.items,_that.page,_that.size,_that.totalElements,_that.totalPages,_that.hasNext);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WorkspaceSummary> items,  int page,  int size,  int totalElements,  int totalPages,  bool hasNext)?  $default,) {final _that = this;
switch (_that) {
case _WorkspacePage() when $default != null:
return $default(_that.items,_that.page,_that.size,_that.totalElements,_that.totalPages,_that.hasNext);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspacePage implements WorkspacePage {
  const _WorkspacePage({final  List<WorkspaceSummary> items = const <WorkspaceSummary>[], this.page = 1, this.size = 12, this.totalElements = 0, this.totalPages = 0, this.hasNext = false}): _items = items;
  

 final  List<WorkspaceSummary> _items;
@override@JsonKey() List<WorkspaceSummary> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  int size;
@override@JsonKey() final  int totalElements;
@override@JsonKey() final  int totalPages;
@override@JsonKey() final  bool hasNext;

/// Create a copy of WorkspacePage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspacePageCopyWith<_WorkspacePage> get copyWith => __$WorkspacePageCopyWithImpl<_WorkspacePage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspacePage&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.page, page) || other.page == page)&&(identical(other.size, size) || other.size == size)&&(identical(other.totalElements, totalElements) || other.totalElements == totalElements)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),page,size,totalElements,totalPages,hasNext);

@override
String toString() {
  return 'WorkspacePage(items: $items, page: $page, size: $size, totalElements: $totalElements, totalPages: $totalPages, hasNext: $hasNext)';
}


}

/// @nodoc
abstract mixin class _$WorkspacePageCopyWith<$Res> implements $WorkspacePageCopyWith<$Res> {
  factory _$WorkspacePageCopyWith(_WorkspacePage value, $Res Function(_WorkspacePage) _then) = __$WorkspacePageCopyWithImpl;
@override @useResult
$Res call({
 List<WorkspaceSummary> items, int page, int size, int totalElements, int totalPages, bool hasNext
});




}
/// @nodoc
class __$WorkspacePageCopyWithImpl<$Res>
    implements _$WorkspacePageCopyWith<$Res> {
  __$WorkspacePageCopyWithImpl(this._self, this._then);

  final _WorkspacePage _self;
  final $Res Function(_WorkspacePage) _then;

/// Create a copy of WorkspacePage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? page = null,Object? size = null,Object? totalElements = null,Object? totalPages = null,Object? hasNext = null,}) {
  return _then(_WorkspacePage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<WorkspaceSummary>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,totalElements: null == totalElements ? _self.totalElements : totalElements // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$WorkspaceItemSuggestion {

 int get id; String get name; String? get address; String? get district; String? get city; WorkspaceCategory? get category; String? get coverImageUrl; double? get pricePerHour; double? get rating;
/// Create a copy of WorkspaceItemSuggestion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceItemSuggestionCopyWith<WorkspaceItemSuggestion> get copyWith => _$WorkspaceItemSuggestionCopyWithImpl<WorkspaceItemSuggestion>(this as WorkspaceItemSuggestion, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceItemSuggestion&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.address, address) || other.address == address)&&(identical(other.district, district) || other.district == district)&&(identical(other.city, city) || other.city == city)&&(identical(other.category, category) || other.category == category)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.pricePerHour, pricePerHour) || other.pricePerHour == pricePerHour)&&(identical(other.rating, rating) || other.rating == rating));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,address,district,city,category,coverImageUrl,pricePerHour,rating);

@override
String toString() {
  return 'WorkspaceItemSuggestion(id: $id, name: $name, address: $address, district: $district, city: $city, category: $category, coverImageUrl: $coverImageUrl, pricePerHour: $pricePerHour, rating: $rating)';
}


}

/// @nodoc
abstract mixin class $WorkspaceItemSuggestionCopyWith<$Res>  {
  factory $WorkspaceItemSuggestionCopyWith(WorkspaceItemSuggestion value, $Res Function(WorkspaceItemSuggestion) _then) = _$WorkspaceItemSuggestionCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? address, String? district, String? city, WorkspaceCategory? category, String? coverImageUrl, double? pricePerHour, double? rating
});




}
/// @nodoc
class _$WorkspaceItemSuggestionCopyWithImpl<$Res>
    implements $WorkspaceItemSuggestionCopyWith<$Res> {
  _$WorkspaceItemSuggestionCopyWithImpl(this._self, this._then);

  final WorkspaceItemSuggestion _self;
  final $Res Function(WorkspaceItemSuggestion) _then;

/// Create a copy of WorkspaceItemSuggestion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? address = freezed,Object? district = freezed,Object? city = freezed,Object? category = freezed,Object? coverImageUrl = freezed,Object? pricePerHour = freezed,Object? rating = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as WorkspaceCategory?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,pricePerHour: freezed == pricePerHour ? _self.pricePerHour : pricePerHour // ignore: cast_nullable_to_non_nullable
as double?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkspaceItemSuggestion].
extension WorkspaceItemSuggestionPatterns on WorkspaceItemSuggestion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceItemSuggestion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceItemSuggestion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceItemSuggestion value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceItemSuggestion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceItemSuggestion value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceItemSuggestion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? address,  String? district,  String? city,  WorkspaceCategory? category,  String? coverImageUrl,  double? pricePerHour,  double? rating)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceItemSuggestion() when $default != null:
return $default(_that.id,_that.name,_that.address,_that.district,_that.city,_that.category,_that.coverImageUrl,_that.pricePerHour,_that.rating);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? address,  String? district,  String? city,  WorkspaceCategory? category,  String? coverImageUrl,  double? pricePerHour,  double? rating)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceItemSuggestion():
return $default(_that.id,_that.name,_that.address,_that.district,_that.city,_that.category,_that.coverImageUrl,_that.pricePerHour,_that.rating);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? address,  String? district,  String? city,  WorkspaceCategory? category,  String? coverImageUrl,  double? pricePerHour,  double? rating)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceItemSuggestion() when $default != null:
return $default(_that.id,_that.name,_that.address,_that.district,_that.city,_that.category,_that.coverImageUrl,_that.pricePerHour,_that.rating);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceItemSuggestion implements WorkspaceItemSuggestion {
  const _WorkspaceItemSuggestion({required this.id, required this.name, this.address, this.district, this.city, this.category, this.coverImageUrl, this.pricePerHour, this.rating});
  

@override final  int id;
@override final  String name;
@override final  String? address;
@override final  String? district;
@override final  String? city;
@override final  WorkspaceCategory? category;
@override final  String? coverImageUrl;
@override final  double? pricePerHour;
@override final  double? rating;

/// Create a copy of WorkspaceItemSuggestion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceItemSuggestionCopyWith<_WorkspaceItemSuggestion> get copyWith => __$WorkspaceItemSuggestionCopyWithImpl<_WorkspaceItemSuggestion>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceItemSuggestion&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.address, address) || other.address == address)&&(identical(other.district, district) || other.district == district)&&(identical(other.city, city) || other.city == city)&&(identical(other.category, category) || other.category == category)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.pricePerHour, pricePerHour) || other.pricePerHour == pricePerHour)&&(identical(other.rating, rating) || other.rating == rating));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,address,district,city,category,coverImageUrl,pricePerHour,rating);

@override
String toString() {
  return 'WorkspaceItemSuggestion(id: $id, name: $name, address: $address, district: $district, city: $city, category: $category, coverImageUrl: $coverImageUrl, pricePerHour: $pricePerHour, rating: $rating)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceItemSuggestionCopyWith<$Res> implements $WorkspaceItemSuggestionCopyWith<$Res> {
  factory _$WorkspaceItemSuggestionCopyWith(_WorkspaceItemSuggestion value, $Res Function(_WorkspaceItemSuggestion) _then) = __$WorkspaceItemSuggestionCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? address, String? district, String? city, WorkspaceCategory? category, String? coverImageUrl, double? pricePerHour, double? rating
});




}
/// @nodoc
class __$WorkspaceItemSuggestionCopyWithImpl<$Res>
    implements _$WorkspaceItemSuggestionCopyWith<$Res> {
  __$WorkspaceItemSuggestionCopyWithImpl(this._self, this._then);

  final _WorkspaceItemSuggestion _self;
  final $Res Function(_WorkspaceItemSuggestion) _then;

/// Create a copy of WorkspaceItemSuggestion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? address = freezed,Object? district = freezed,Object? city = freezed,Object? category = freezed,Object? coverImageUrl = freezed,Object? pricePerHour = freezed,Object? rating = freezed,}) {
  return _then(_WorkspaceItemSuggestion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as WorkspaceCategory?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,pricePerHour: freezed == pricePerHour ? _self.pricePerHour : pricePerHour // ignore: cast_nullable_to_non_nullable
as double?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

/// @nodoc
mixin _$LocationSuggestion {

 String get label; String get type; String? get city; String? get district;
/// Create a copy of LocationSuggestion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationSuggestionCopyWith<LocationSuggestion> get copyWith => _$LocationSuggestionCopyWithImpl<LocationSuggestion>(this as LocationSuggestion, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationSuggestion&&(identical(other.label, label) || other.label == label)&&(identical(other.type, type) || other.type == type)&&(identical(other.city, city) || other.city == city)&&(identical(other.district, district) || other.district == district));
}


@override
int get hashCode => Object.hash(runtimeType,label,type,city,district);

@override
String toString() {
  return 'LocationSuggestion(label: $label, type: $type, city: $city, district: $district)';
}


}

/// @nodoc
abstract mixin class $LocationSuggestionCopyWith<$Res>  {
  factory $LocationSuggestionCopyWith(LocationSuggestion value, $Res Function(LocationSuggestion) _then) = _$LocationSuggestionCopyWithImpl;
@useResult
$Res call({
 String label, String type, String? city, String? district
});




}
/// @nodoc
class _$LocationSuggestionCopyWithImpl<$Res>
    implements $LocationSuggestionCopyWith<$Res> {
  _$LocationSuggestionCopyWithImpl(this._self, this._then);

  final LocationSuggestion _self;
  final $Res Function(LocationSuggestion) _then;

/// Create a copy of LocationSuggestion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? type = null,Object? city = freezed,Object? district = freezed,}) {
  return _then(_self.copyWith(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LocationSuggestion].
extension LocationSuggestionPatterns on LocationSuggestion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationSuggestion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationSuggestion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationSuggestion value)  $default,){
final _that = this;
switch (_that) {
case _LocationSuggestion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationSuggestion value)?  $default,){
final _that = this;
switch (_that) {
case _LocationSuggestion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  String type,  String? city,  String? district)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationSuggestion() when $default != null:
return $default(_that.label,_that.type,_that.city,_that.district);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  String type,  String? city,  String? district)  $default,) {final _that = this;
switch (_that) {
case _LocationSuggestion():
return $default(_that.label,_that.type,_that.city,_that.district);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  String type,  String? city,  String? district)?  $default,) {final _that = this;
switch (_that) {
case _LocationSuggestion() when $default != null:
return $default(_that.label,_that.type,_that.city,_that.district);case _:
  return null;

}
}

}

/// @nodoc


class _LocationSuggestion implements LocationSuggestion {
  const _LocationSuggestion({required this.label, required this.type, this.city, this.district});
  

@override final  String label;
@override final  String type;
@override final  String? city;
@override final  String? district;

/// Create a copy of LocationSuggestion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationSuggestionCopyWith<_LocationSuggestion> get copyWith => __$LocationSuggestionCopyWithImpl<_LocationSuggestion>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationSuggestion&&(identical(other.label, label) || other.label == label)&&(identical(other.type, type) || other.type == type)&&(identical(other.city, city) || other.city == city)&&(identical(other.district, district) || other.district == district));
}


@override
int get hashCode => Object.hash(runtimeType,label,type,city,district);

@override
String toString() {
  return 'LocationSuggestion(label: $label, type: $type, city: $city, district: $district)';
}


}

/// @nodoc
abstract mixin class _$LocationSuggestionCopyWith<$Res> implements $LocationSuggestionCopyWith<$Res> {
  factory _$LocationSuggestionCopyWith(_LocationSuggestion value, $Res Function(_LocationSuggestion) _then) = __$LocationSuggestionCopyWithImpl;
@override @useResult
$Res call({
 String label, String type, String? city, String? district
});




}
/// @nodoc
class __$LocationSuggestionCopyWithImpl<$Res>
    implements _$LocationSuggestionCopyWith<$Res> {
  __$LocationSuggestionCopyWithImpl(this._self, this._then);

  final _LocationSuggestion _self;
  final $Res Function(_LocationSuggestion) _then;

/// Create a copy of LocationSuggestion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? type = null,Object? city = freezed,Object? district = freezed,}) {
  return _then(_LocationSuggestion(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$CategorySuggestion {

 WorkspaceCategory get category; String get label; String? get description;
/// Create a copy of CategorySuggestion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategorySuggestionCopyWith<CategorySuggestion> get copyWith => _$CategorySuggestionCopyWithImpl<CategorySuggestion>(this as CategorySuggestion, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategorySuggestion&&(identical(other.category, category) || other.category == category)&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode => Object.hash(runtimeType,category,label,description);

@override
String toString() {
  return 'CategorySuggestion(category: $category, label: $label, description: $description)';
}


}

/// @nodoc
abstract mixin class $CategorySuggestionCopyWith<$Res>  {
  factory $CategorySuggestionCopyWith(CategorySuggestion value, $Res Function(CategorySuggestion) _then) = _$CategorySuggestionCopyWithImpl;
@useResult
$Res call({
 WorkspaceCategory category, String label, String? description
});




}
/// @nodoc
class _$CategorySuggestionCopyWithImpl<$Res>
    implements $CategorySuggestionCopyWith<$Res> {
  _$CategorySuggestionCopyWithImpl(this._self, this._then);

  final CategorySuggestion _self;
  final $Res Function(CategorySuggestion) _then;

/// Create a copy of CategorySuggestion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? category = null,Object? label = null,Object? description = freezed,}) {
  return _then(_self.copyWith(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as WorkspaceCategory,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CategorySuggestion].
extension CategorySuggestionPatterns on CategorySuggestion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategorySuggestion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategorySuggestion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategorySuggestion value)  $default,){
final _that = this;
switch (_that) {
case _CategorySuggestion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategorySuggestion value)?  $default,){
final _that = this;
switch (_that) {
case _CategorySuggestion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WorkspaceCategory category,  String label,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategorySuggestion() when $default != null:
return $default(_that.category,_that.label,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WorkspaceCategory category,  String label,  String? description)  $default,) {final _that = this;
switch (_that) {
case _CategorySuggestion():
return $default(_that.category,_that.label,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WorkspaceCategory category,  String label,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _CategorySuggestion() when $default != null:
return $default(_that.category,_that.label,_that.description);case _:
  return null;

}
}

}

/// @nodoc


class _CategorySuggestion implements CategorySuggestion {
  const _CategorySuggestion({required this.category, required this.label, this.description});
  

@override final  WorkspaceCategory category;
@override final  String label;
@override final  String? description;

/// Create a copy of CategorySuggestion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategorySuggestionCopyWith<_CategorySuggestion> get copyWith => __$CategorySuggestionCopyWithImpl<_CategorySuggestion>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategorySuggestion&&(identical(other.category, category) || other.category == category)&&(identical(other.label, label) || other.label == label)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode => Object.hash(runtimeType,category,label,description);

@override
String toString() {
  return 'CategorySuggestion(category: $category, label: $label, description: $description)';
}


}

/// @nodoc
abstract mixin class _$CategorySuggestionCopyWith<$Res> implements $CategorySuggestionCopyWith<$Res> {
  factory _$CategorySuggestionCopyWith(_CategorySuggestion value, $Res Function(_CategorySuggestion) _then) = __$CategorySuggestionCopyWithImpl;
@override @useResult
$Res call({
 WorkspaceCategory category, String label, String? description
});




}
/// @nodoc
class __$CategorySuggestionCopyWithImpl<$Res>
    implements _$CategorySuggestionCopyWith<$Res> {
  __$CategorySuggestionCopyWithImpl(this._self, this._then);

  final _CategorySuggestion _self;
  final $Res Function(_CategorySuggestion) _then;

/// Create a copy of CategorySuggestion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? category = null,Object? label = null,Object? description = freezed,}) {
  return _then(_CategorySuggestion(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as WorkspaceCategory,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$WorkspaceSuggestions {

 List<WorkspaceItemSuggestion> get workspaces; List<LocationSuggestion> get locations; List<CategorySuggestion> get categories;
/// Create a copy of WorkspaceSuggestions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceSuggestionsCopyWith<WorkspaceSuggestions> get copyWith => _$WorkspaceSuggestionsCopyWithImpl<WorkspaceSuggestions>(this as WorkspaceSuggestions, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceSuggestions&&const DeepCollectionEquality().equals(other.workspaces, workspaces)&&const DeepCollectionEquality().equals(other.locations, locations)&&const DeepCollectionEquality().equals(other.categories, categories));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(workspaces),const DeepCollectionEquality().hash(locations),const DeepCollectionEquality().hash(categories));

@override
String toString() {
  return 'WorkspaceSuggestions(workspaces: $workspaces, locations: $locations, categories: $categories)';
}


}

/// @nodoc
abstract mixin class $WorkspaceSuggestionsCopyWith<$Res>  {
  factory $WorkspaceSuggestionsCopyWith(WorkspaceSuggestions value, $Res Function(WorkspaceSuggestions) _then) = _$WorkspaceSuggestionsCopyWithImpl;
@useResult
$Res call({
 List<WorkspaceItemSuggestion> workspaces, List<LocationSuggestion> locations, List<CategorySuggestion> categories
});




}
/// @nodoc
class _$WorkspaceSuggestionsCopyWithImpl<$Res>
    implements $WorkspaceSuggestionsCopyWith<$Res> {
  _$WorkspaceSuggestionsCopyWithImpl(this._self, this._then);

  final WorkspaceSuggestions _self;
  final $Res Function(WorkspaceSuggestions) _then;

/// Create a copy of WorkspaceSuggestions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workspaces = null,Object? locations = null,Object? categories = null,}) {
  return _then(_self.copyWith(
workspaces: null == workspaces ? _self.workspaces : workspaces // ignore: cast_nullable_to_non_nullable
as List<WorkspaceItemSuggestion>,locations: null == locations ? _self.locations : locations // ignore: cast_nullable_to_non_nullable
as List<LocationSuggestion>,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategorySuggestion>,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkspaceSuggestions].
extension WorkspaceSuggestionsPatterns on WorkspaceSuggestions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceSuggestions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceSuggestions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceSuggestions value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceSuggestions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceSuggestions value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceSuggestions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WorkspaceItemSuggestion> workspaces,  List<LocationSuggestion> locations,  List<CategorySuggestion> categories)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceSuggestions() when $default != null:
return $default(_that.workspaces,_that.locations,_that.categories);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WorkspaceItemSuggestion> workspaces,  List<LocationSuggestion> locations,  List<CategorySuggestion> categories)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceSuggestions():
return $default(_that.workspaces,_that.locations,_that.categories);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WorkspaceItemSuggestion> workspaces,  List<LocationSuggestion> locations,  List<CategorySuggestion> categories)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceSuggestions() when $default != null:
return $default(_that.workspaces,_that.locations,_that.categories);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceSuggestions implements WorkspaceSuggestions {
  const _WorkspaceSuggestions({final  List<WorkspaceItemSuggestion> workspaces = const <WorkspaceItemSuggestion>[], final  List<LocationSuggestion> locations = const <LocationSuggestion>[], final  List<CategorySuggestion> categories = const <CategorySuggestion>[]}): _workspaces = workspaces,_locations = locations,_categories = categories;
  

 final  List<WorkspaceItemSuggestion> _workspaces;
@override@JsonKey() List<WorkspaceItemSuggestion> get workspaces {
  if (_workspaces is EqualUnmodifiableListView) return _workspaces;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_workspaces);
}

 final  List<LocationSuggestion> _locations;
@override@JsonKey() List<LocationSuggestion> get locations {
  if (_locations is EqualUnmodifiableListView) return _locations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_locations);
}

 final  List<CategorySuggestion> _categories;
@override@JsonKey() List<CategorySuggestion> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}


/// Create a copy of WorkspaceSuggestions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceSuggestionsCopyWith<_WorkspaceSuggestions> get copyWith => __$WorkspaceSuggestionsCopyWithImpl<_WorkspaceSuggestions>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceSuggestions&&const DeepCollectionEquality().equals(other._workspaces, _workspaces)&&const DeepCollectionEquality().equals(other._locations, _locations)&&const DeepCollectionEquality().equals(other._categories, _categories));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_workspaces),const DeepCollectionEquality().hash(_locations),const DeepCollectionEquality().hash(_categories));

@override
String toString() {
  return 'WorkspaceSuggestions(workspaces: $workspaces, locations: $locations, categories: $categories)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceSuggestionsCopyWith<$Res> implements $WorkspaceSuggestionsCopyWith<$Res> {
  factory _$WorkspaceSuggestionsCopyWith(_WorkspaceSuggestions value, $Res Function(_WorkspaceSuggestions) _then) = __$WorkspaceSuggestionsCopyWithImpl;
@override @useResult
$Res call({
 List<WorkspaceItemSuggestion> workspaces, List<LocationSuggestion> locations, List<CategorySuggestion> categories
});




}
/// @nodoc
class __$WorkspaceSuggestionsCopyWithImpl<$Res>
    implements _$WorkspaceSuggestionsCopyWith<$Res> {
  __$WorkspaceSuggestionsCopyWithImpl(this._self, this._then);

  final _WorkspaceSuggestions _self;
  final $Res Function(_WorkspaceSuggestions) _then;

/// Create a copy of WorkspaceSuggestions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workspaces = null,Object? locations = null,Object? categories = null,}) {
  return _then(_WorkspaceSuggestions(
workspaces: null == workspaces ? _self._workspaces : workspaces // ignore: cast_nullable_to_non_nullable
as List<WorkspaceItemSuggestion>,locations: null == locations ? _self._locations : locations // ignore: cast_nullable_to_non_nullable
as List<LocationSuggestion>,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategorySuggestion>,
  ));
}


}

/// @nodoc
mixin _$SearchCalendarInterval {

 String get start; String get end;
/// Create a copy of SearchCalendarInterval
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchCalendarIntervalCopyWith<SearchCalendarInterval> get copyWith => _$SearchCalendarIntervalCopyWithImpl<SearchCalendarInterval>(this as SearchCalendarInterval, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchCalendarInterval&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end));
}


@override
int get hashCode => Object.hash(runtimeType,start,end);

@override
String toString() {
  return 'SearchCalendarInterval(start: $start, end: $end)';
}


}

/// @nodoc
abstract mixin class $SearchCalendarIntervalCopyWith<$Res>  {
  factory $SearchCalendarIntervalCopyWith(SearchCalendarInterval value, $Res Function(SearchCalendarInterval) _then) = _$SearchCalendarIntervalCopyWithImpl;
@useResult
$Res call({
 String start, String end
});




}
/// @nodoc
class _$SearchCalendarIntervalCopyWithImpl<$Res>
    implements $SearchCalendarIntervalCopyWith<$Res> {
  _$SearchCalendarIntervalCopyWithImpl(this._self, this._then);

  final SearchCalendarInterval _self;
  final $Res Function(SearchCalendarInterval) _then;

/// Create a copy of SearchCalendarInterval
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? start = null,Object? end = null,}) {
  return _then(_self.copyWith(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as String,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchCalendarInterval].
extension SearchCalendarIntervalPatterns on SearchCalendarInterval {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchCalendarInterval value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchCalendarInterval() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchCalendarInterval value)  $default,){
final _that = this;
switch (_that) {
case _SearchCalendarInterval():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchCalendarInterval value)?  $default,){
final _that = this;
switch (_that) {
case _SearchCalendarInterval() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String start,  String end)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchCalendarInterval() when $default != null:
return $default(_that.start,_that.end);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String start,  String end)  $default,) {final _that = this;
switch (_that) {
case _SearchCalendarInterval():
return $default(_that.start,_that.end);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String start,  String end)?  $default,) {final _that = this;
switch (_that) {
case _SearchCalendarInterval() when $default != null:
return $default(_that.start,_that.end);case _:
  return null;

}
}

}

/// @nodoc


class _SearchCalendarInterval implements SearchCalendarInterval {
  const _SearchCalendarInterval({required this.start, required this.end});
  

@override final  String start;
@override final  String end;

/// Create a copy of SearchCalendarInterval
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchCalendarIntervalCopyWith<_SearchCalendarInterval> get copyWith => __$SearchCalendarIntervalCopyWithImpl<_SearchCalendarInterval>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchCalendarInterval&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end));
}


@override
int get hashCode => Object.hash(runtimeType,start,end);

@override
String toString() {
  return 'SearchCalendarInterval(start: $start, end: $end)';
}


}

/// @nodoc
abstract mixin class _$SearchCalendarIntervalCopyWith<$Res> implements $SearchCalendarIntervalCopyWith<$Res> {
  factory _$SearchCalendarIntervalCopyWith(_SearchCalendarInterval value, $Res Function(_SearchCalendarInterval) _then) = __$SearchCalendarIntervalCopyWithImpl;
@override @useResult
$Res call({
 String start, String end
});




}
/// @nodoc
class __$SearchCalendarIntervalCopyWithImpl<$Res>
    implements _$SearchCalendarIntervalCopyWith<$Res> {
  __$SearchCalendarIntervalCopyWithImpl(this._self, this._then);

  final _SearchCalendarInterval _self;
  final $Res Function(_SearchCalendarInterval) _then;

/// Create a copy of SearchCalendarInterval
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? start = null,Object? end = null,}) {
  return _then(_SearchCalendarInterval(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as String,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$SearchCalendarResult {

 String get from; String get to; String get timezone; List<SearchCalendarInterval> get intervals;
/// Create a copy of SearchCalendarResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchCalendarResultCopyWith<SearchCalendarResult> get copyWith => _$SearchCalendarResultCopyWithImpl<SearchCalendarResult>(this as SearchCalendarResult, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchCalendarResult&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&const DeepCollectionEquality().equals(other.intervals, intervals));
}


@override
int get hashCode => Object.hash(runtimeType,from,to,timezone,const DeepCollectionEquality().hash(intervals));

@override
String toString() {
  return 'SearchCalendarResult(from: $from, to: $to, timezone: $timezone, intervals: $intervals)';
}


}

/// @nodoc
abstract mixin class $SearchCalendarResultCopyWith<$Res>  {
  factory $SearchCalendarResultCopyWith(SearchCalendarResult value, $Res Function(SearchCalendarResult) _then) = _$SearchCalendarResultCopyWithImpl;
@useResult
$Res call({
 String from, String to, String timezone, List<SearchCalendarInterval> intervals
});




}
/// @nodoc
class _$SearchCalendarResultCopyWithImpl<$Res>
    implements $SearchCalendarResultCopyWith<$Res> {
  _$SearchCalendarResultCopyWithImpl(this._self, this._then);

  final SearchCalendarResult _self;
  final $Res Function(SearchCalendarResult) _then;

/// Create a copy of SearchCalendarResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? from = null,Object? to = null,Object? timezone = null,Object? intervals = null,}) {
  return _then(_self.copyWith(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,intervals: null == intervals ? _self.intervals : intervals // ignore: cast_nullable_to_non_nullable
as List<SearchCalendarInterval>,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchCalendarResult].
extension SearchCalendarResultPatterns on SearchCalendarResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchCalendarResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchCalendarResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchCalendarResult value)  $default,){
final _that = this;
switch (_that) {
case _SearchCalendarResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchCalendarResult value)?  $default,){
final _that = this;
switch (_that) {
case _SearchCalendarResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String from,  String to,  String timezone,  List<SearchCalendarInterval> intervals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchCalendarResult() when $default != null:
return $default(_that.from,_that.to,_that.timezone,_that.intervals);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String from,  String to,  String timezone,  List<SearchCalendarInterval> intervals)  $default,) {final _that = this;
switch (_that) {
case _SearchCalendarResult():
return $default(_that.from,_that.to,_that.timezone,_that.intervals);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String from,  String to,  String timezone,  List<SearchCalendarInterval> intervals)?  $default,) {final _that = this;
switch (_that) {
case _SearchCalendarResult() when $default != null:
return $default(_that.from,_that.to,_that.timezone,_that.intervals);case _:
  return null;

}
}

}

/// @nodoc


class _SearchCalendarResult implements SearchCalendarResult {
  const _SearchCalendarResult({required this.from, required this.to, required this.timezone, final  List<SearchCalendarInterval> intervals = const <SearchCalendarInterval>[]}): _intervals = intervals;
  

@override final  String from;
@override final  String to;
@override final  String timezone;
 final  List<SearchCalendarInterval> _intervals;
@override@JsonKey() List<SearchCalendarInterval> get intervals {
  if (_intervals is EqualUnmodifiableListView) return _intervals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_intervals);
}


/// Create a copy of SearchCalendarResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchCalendarResultCopyWith<_SearchCalendarResult> get copyWith => __$SearchCalendarResultCopyWithImpl<_SearchCalendarResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchCalendarResult&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&const DeepCollectionEquality().equals(other._intervals, _intervals));
}


@override
int get hashCode => Object.hash(runtimeType,from,to,timezone,const DeepCollectionEquality().hash(_intervals));

@override
String toString() {
  return 'SearchCalendarResult(from: $from, to: $to, timezone: $timezone, intervals: $intervals)';
}


}

/// @nodoc
abstract mixin class _$SearchCalendarResultCopyWith<$Res> implements $SearchCalendarResultCopyWith<$Res> {
  factory _$SearchCalendarResultCopyWith(_SearchCalendarResult value, $Res Function(_SearchCalendarResult) _then) = __$SearchCalendarResultCopyWithImpl;
@override @useResult
$Res call({
 String from, String to, String timezone, List<SearchCalendarInterval> intervals
});




}
/// @nodoc
class __$SearchCalendarResultCopyWithImpl<$Res>
    implements _$SearchCalendarResultCopyWith<$Res> {
  __$SearchCalendarResultCopyWithImpl(this._self, this._then);

  final _SearchCalendarResult _self;
  final $Res Function(_SearchCalendarResult) _then;

/// Create a copy of SearchCalendarResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? from = null,Object? to = null,Object? timezone = null,Object? intervals = null,}) {
  return _then(_SearchCalendarResult(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,intervals: null == intervals ? _self._intervals : intervals // ignore: cast_nullable_to_non_nullable
as List<SearchCalendarInterval>,
  ));
}


}

/// @nodoc
mixin _$SavedSearchCriteria {

 String? get search; String? get category; String? get city; String? get district; double? get minPrice; double? get maxPrice; List<int> get amenityIds; List<String> get seatTypes; double? get minRating; String? get sortBy; String? get sortOrder;
/// Create a copy of SavedSearchCriteria
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedSearchCriteriaCopyWith<SavedSearchCriteria> get copyWith => _$SavedSearchCriteriaCopyWithImpl<SavedSearchCriteria>(this as SavedSearchCriteria, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedSearchCriteria&&(identical(other.search, search) || other.search == search)&&(identical(other.category, category) || other.category == category)&&(identical(other.city, city) || other.city == city)&&(identical(other.district, district) || other.district == district)&&(identical(other.minPrice, minPrice) || other.minPrice == minPrice)&&(identical(other.maxPrice, maxPrice) || other.maxPrice == maxPrice)&&const DeepCollectionEquality().equals(other.amenityIds, amenityIds)&&const DeepCollectionEquality().equals(other.seatTypes, seatTypes)&&(identical(other.minRating, minRating) || other.minRating == minRating)&&(identical(other.sortBy, sortBy) || other.sortBy == sortBy)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}


@override
int get hashCode => Object.hash(runtimeType,search,category,city,district,minPrice,maxPrice,const DeepCollectionEquality().hash(amenityIds),const DeepCollectionEquality().hash(seatTypes),minRating,sortBy,sortOrder);

@override
String toString() {
  return 'SavedSearchCriteria(search: $search, category: $category, city: $city, district: $district, minPrice: $minPrice, maxPrice: $maxPrice, amenityIds: $amenityIds, seatTypes: $seatTypes, minRating: $minRating, sortBy: $sortBy, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class $SavedSearchCriteriaCopyWith<$Res>  {
  factory $SavedSearchCriteriaCopyWith(SavedSearchCriteria value, $Res Function(SavedSearchCriteria) _then) = _$SavedSearchCriteriaCopyWithImpl;
@useResult
$Res call({
 String? search, String? category, String? city, String? district, double? minPrice, double? maxPrice, List<int> amenityIds, List<String> seatTypes, double? minRating, String? sortBy, String? sortOrder
});




}
/// @nodoc
class _$SavedSearchCriteriaCopyWithImpl<$Res>
    implements $SavedSearchCriteriaCopyWith<$Res> {
  _$SavedSearchCriteriaCopyWithImpl(this._self, this._then);

  final SavedSearchCriteria _self;
  final $Res Function(SavedSearchCriteria) _then;

/// Create a copy of SavedSearchCriteria
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? search = freezed,Object? category = freezed,Object? city = freezed,Object? district = freezed,Object? minPrice = freezed,Object? maxPrice = freezed,Object? amenityIds = null,Object? seatTypes = null,Object? minRating = freezed,Object? sortBy = freezed,Object? sortOrder = freezed,}) {
  return _then(_self.copyWith(
search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,minPrice: freezed == minPrice ? _self.minPrice : minPrice // ignore: cast_nullable_to_non_nullable
as double?,maxPrice: freezed == maxPrice ? _self.maxPrice : maxPrice // ignore: cast_nullable_to_non_nullable
as double?,amenityIds: null == amenityIds ? _self.amenityIds : amenityIds // ignore: cast_nullable_to_non_nullable
as List<int>,seatTypes: null == seatTypes ? _self.seatTypes : seatTypes // ignore: cast_nullable_to_non_nullable
as List<String>,minRating: freezed == minRating ? _self.minRating : minRating // ignore: cast_nullable_to_non_nullable
as double?,sortBy: freezed == sortBy ? _self.sortBy : sortBy // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: freezed == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SavedSearchCriteria].
extension SavedSearchCriteriaPatterns on SavedSearchCriteria {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SavedSearchCriteria value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SavedSearchCriteria() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SavedSearchCriteria value)  $default,){
final _that = this;
switch (_that) {
case _SavedSearchCriteria():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SavedSearchCriteria value)?  $default,){
final _that = this;
switch (_that) {
case _SavedSearchCriteria() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? search,  String? category,  String? city,  String? district,  double? minPrice,  double? maxPrice,  List<int> amenityIds,  List<String> seatTypes,  double? minRating,  String? sortBy,  String? sortOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SavedSearchCriteria() when $default != null:
return $default(_that.search,_that.category,_that.city,_that.district,_that.minPrice,_that.maxPrice,_that.amenityIds,_that.seatTypes,_that.minRating,_that.sortBy,_that.sortOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? search,  String? category,  String? city,  String? district,  double? minPrice,  double? maxPrice,  List<int> amenityIds,  List<String> seatTypes,  double? minRating,  String? sortBy,  String? sortOrder)  $default,) {final _that = this;
switch (_that) {
case _SavedSearchCriteria():
return $default(_that.search,_that.category,_that.city,_that.district,_that.minPrice,_that.maxPrice,_that.amenityIds,_that.seatTypes,_that.minRating,_that.sortBy,_that.sortOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? search,  String? category,  String? city,  String? district,  double? minPrice,  double? maxPrice,  List<int> amenityIds,  List<String> seatTypes,  double? minRating,  String? sortBy,  String? sortOrder)?  $default,) {final _that = this;
switch (_that) {
case _SavedSearchCriteria() when $default != null:
return $default(_that.search,_that.category,_that.city,_that.district,_that.minPrice,_that.maxPrice,_that.amenityIds,_that.seatTypes,_that.minRating,_that.sortBy,_that.sortOrder);case _:
  return null;

}
}

}

/// @nodoc


class _SavedSearchCriteria implements SavedSearchCriteria {
  const _SavedSearchCriteria({this.search, this.category, this.city, this.district, this.minPrice, this.maxPrice, final  List<int> amenityIds = const <int>[], final  List<String> seatTypes = const <String>[], this.minRating, this.sortBy, this.sortOrder}): _amenityIds = amenityIds,_seatTypes = seatTypes;
  

@override final  String? search;
@override final  String? category;
@override final  String? city;
@override final  String? district;
@override final  double? minPrice;
@override final  double? maxPrice;
 final  List<int> _amenityIds;
@override@JsonKey() List<int> get amenityIds {
  if (_amenityIds is EqualUnmodifiableListView) return _amenityIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_amenityIds);
}

 final  List<String> _seatTypes;
@override@JsonKey() List<String> get seatTypes {
  if (_seatTypes is EqualUnmodifiableListView) return _seatTypes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_seatTypes);
}

@override final  double? minRating;
@override final  String? sortBy;
@override final  String? sortOrder;

/// Create a copy of SavedSearchCriteria
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavedSearchCriteriaCopyWith<_SavedSearchCriteria> get copyWith => __$SavedSearchCriteriaCopyWithImpl<_SavedSearchCriteria>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavedSearchCriteria&&(identical(other.search, search) || other.search == search)&&(identical(other.category, category) || other.category == category)&&(identical(other.city, city) || other.city == city)&&(identical(other.district, district) || other.district == district)&&(identical(other.minPrice, minPrice) || other.minPrice == minPrice)&&(identical(other.maxPrice, maxPrice) || other.maxPrice == maxPrice)&&const DeepCollectionEquality().equals(other._amenityIds, _amenityIds)&&const DeepCollectionEquality().equals(other._seatTypes, _seatTypes)&&(identical(other.minRating, minRating) || other.minRating == minRating)&&(identical(other.sortBy, sortBy) || other.sortBy == sortBy)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}


@override
int get hashCode => Object.hash(runtimeType,search,category,city,district,minPrice,maxPrice,const DeepCollectionEquality().hash(_amenityIds),const DeepCollectionEquality().hash(_seatTypes),minRating,sortBy,sortOrder);

@override
String toString() {
  return 'SavedSearchCriteria(search: $search, category: $category, city: $city, district: $district, minPrice: $minPrice, maxPrice: $maxPrice, amenityIds: $amenityIds, seatTypes: $seatTypes, minRating: $minRating, sortBy: $sortBy, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class _$SavedSearchCriteriaCopyWith<$Res> implements $SavedSearchCriteriaCopyWith<$Res> {
  factory _$SavedSearchCriteriaCopyWith(_SavedSearchCriteria value, $Res Function(_SavedSearchCriteria) _then) = __$SavedSearchCriteriaCopyWithImpl;
@override @useResult
$Res call({
 String? search, String? category, String? city, String? district, double? minPrice, double? maxPrice, List<int> amenityIds, List<String> seatTypes, double? minRating, String? sortBy, String? sortOrder
});




}
/// @nodoc
class __$SavedSearchCriteriaCopyWithImpl<$Res>
    implements _$SavedSearchCriteriaCopyWith<$Res> {
  __$SavedSearchCriteriaCopyWithImpl(this._self, this._then);

  final _SavedSearchCriteria _self;
  final $Res Function(_SavedSearchCriteria) _then;

/// Create a copy of SavedSearchCriteria
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? search = freezed,Object? category = freezed,Object? city = freezed,Object? district = freezed,Object? minPrice = freezed,Object? maxPrice = freezed,Object? amenityIds = null,Object? seatTypes = null,Object? minRating = freezed,Object? sortBy = freezed,Object? sortOrder = freezed,}) {
  return _then(_SavedSearchCriteria(
search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,minPrice: freezed == minPrice ? _self.minPrice : minPrice // ignore: cast_nullable_to_non_nullable
as double?,maxPrice: freezed == maxPrice ? _self.maxPrice : maxPrice // ignore: cast_nullable_to_non_nullable
as double?,amenityIds: null == amenityIds ? _self._amenityIds : amenityIds // ignore: cast_nullable_to_non_nullable
as List<int>,seatTypes: null == seatTypes ? _self._seatTypes : seatTypes // ignore: cast_nullable_to_non_nullable
as List<String>,minRating: freezed == minRating ? _self.minRating : minRating // ignore: cast_nullable_to_non_nullable
as double?,sortBy: freezed == sortBy ? _self.sortBy : sortBy // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: freezed == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$SavedSearchFilter {

 int get id; String get name; SavedSearchCriteria get criteria; String? get createdAt;
/// Create a copy of SavedSearchFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedSearchFilterCopyWith<SavedSearchFilter> get copyWith => _$SavedSearchFilterCopyWithImpl<SavedSearchFilter>(this as SavedSearchFilter, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedSearchFilter&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.criteria, criteria) || other.criteria == criteria)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,criteria,createdAt);

@override
String toString() {
  return 'SavedSearchFilter(id: $id, name: $name, criteria: $criteria, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $SavedSearchFilterCopyWith<$Res>  {
  factory $SavedSearchFilterCopyWith(SavedSearchFilter value, $Res Function(SavedSearchFilter) _then) = _$SavedSearchFilterCopyWithImpl;
@useResult
$Res call({
 int id, String name, SavedSearchCriteria criteria, String? createdAt
});


$SavedSearchCriteriaCopyWith<$Res> get criteria;

}
/// @nodoc
class _$SavedSearchFilterCopyWithImpl<$Res>
    implements $SavedSearchFilterCopyWith<$Res> {
  _$SavedSearchFilterCopyWithImpl(this._self, this._then);

  final SavedSearchFilter _self;
  final $Res Function(SavedSearchFilter) _then;

/// Create a copy of SavedSearchFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? criteria = null,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,criteria: null == criteria ? _self.criteria : criteria // ignore: cast_nullable_to_non_nullable
as SavedSearchCriteria,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of SavedSearchFilter
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SavedSearchCriteriaCopyWith<$Res> get criteria {
  
  return $SavedSearchCriteriaCopyWith<$Res>(_self.criteria, (value) {
    return _then(_self.copyWith(criteria: value));
  });
}
}


/// Adds pattern-matching-related methods to [SavedSearchFilter].
extension SavedSearchFilterPatterns on SavedSearchFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SavedSearchFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SavedSearchFilter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SavedSearchFilter value)  $default,){
final _that = this;
switch (_that) {
case _SavedSearchFilter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SavedSearchFilter value)?  $default,){
final _that = this;
switch (_that) {
case _SavedSearchFilter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  SavedSearchCriteria criteria,  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SavedSearchFilter() when $default != null:
return $default(_that.id,_that.name,_that.criteria,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  SavedSearchCriteria criteria,  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _SavedSearchFilter():
return $default(_that.id,_that.name,_that.criteria,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  SavedSearchCriteria criteria,  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _SavedSearchFilter() when $default != null:
return $default(_that.id,_that.name,_that.criteria,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _SavedSearchFilter implements SavedSearchFilter {
  const _SavedSearchFilter({required this.id, required this.name, required this.criteria, this.createdAt});
  

@override final  int id;
@override final  String name;
@override final  SavedSearchCriteria criteria;
@override final  String? createdAt;

/// Create a copy of SavedSearchFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavedSearchFilterCopyWith<_SavedSearchFilter> get copyWith => __$SavedSearchFilterCopyWithImpl<_SavedSearchFilter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavedSearchFilter&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.criteria, criteria) || other.criteria == criteria)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,criteria,createdAt);

@override
String toString() {
  return 'SavedSearchFilter(id: $id, name: $name, criteria: $criteria, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$SavedSearchFilterCopyWith<$Res> implements $SavedSearchFilterCopyWith<$Res> {
  factory _$SavedSearchFilterCopyWith(_SavedSearchFilter value, $Res Function(_SavedSearchFilter) _then) = __$SavedSearchFilterCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, SavedSearchCriteria criteria, String? createdAt
});


@override $SavedSearchCriteriaCopyWith<$Res> get criteria;

}
/// @nodoc
class __$SavedSearchFilterCopyWithImpl<$Res>
    implements _$SavedSearchFilterCopyWith<$Res> {
  __$SavedSearchFilterCopyWithImpl(this._self, this._then);

  final _SavedSearchFilter _self;
  final $Res Function(_SavedSearchFilter) _then;

/// Create a copy of SavedSearchFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? criteria = null,Object? createdAt = freezed,}) {
  return _then(_SavedSearchFilter(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,criteria: null == criteria ? _self.criteria : criteria // ignore: cast_nullable_to_non_nullable
as SavedSearchCriteria,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of SavedSearchFilter
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SavedSearchCriteriaCopyWith<$Res> get criteria {
  
  return $SavedSearchCriteriaCopyWith<$Res>(_self.criteria, (value) {
    return _then(_self.copyWith(criteria: value));
  });
}
}

/// @nodoc
mixin _$WorkspaceReviewItem {

 int get id; String get authorName; String? get avatarUrl; int get rating; String? get content; Map<String, int> get dimensionRatings; List<String> get photoUrls; String? get organizerReply; String? get repliedAt; String? get createdAt; int? get resourceId; String? get resourceName; String? get resourceCode; int get helpfulCount; bool get userHasReacted;
/// Create a copy of WorkspaceReviewItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceReviewItemCopyWith<WorkspaceReviewItem> get copyWith => _$WorkspaceReviewItemCopyWithImpl<WorkspaceReviewItem>(this as WorkspaceReviewItem, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceReviewItem&&(identical(other.id, id) || other.id == id)&&(identical(other.authorName, authorName) || other.authorName == authorName)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.content, content) || other.content == content)&&const DeepCollectionEquality().equals(other.dimensionRatings, dimensionRatings)&&const DeepCollectionEquality().equals(other.photoUrls, photoUrls)&&(identical(other.organizerReply, organizerReply) || other.organizerReply == organizerReply)&&(identical(other.repliedAt, repliedAt) || other.repliedAt == repliedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.resourceName, resourceName) || other.resourceName == resourceName)&&(identical(other.resourceCode, resourceCode) || other.resourceCode == resourceCode)&&(identical(other.helpfulCount, helpfulCount) || other.helpfulCount == helpfulCount)&&(identical(other.userHasReacted, userHasReacted) || other.userHasReacted == userHasReacted));
}


@override
int get hashCode => Object.hash(runtimeType,id,authorName,avatarUrl,rating,content,const DeepCollectionEquality().hash(dimensionRatings),const DeepCollectionEquality().hash(photoUrls),organizerReply,repliedAt,createdAt,resourceId,resourceName,resourceCode,helpfulCount,userHasReacted);

@override
String toString() {
  return 'WorkspaceReviewItem(id: $id, authorName: $authorName, avatarUrl: $avatarUrl, rating: $rating, content: $content, dimensionRatings: $dimensionRatings, photoUrls: $photoUrls, organizerReply: $organizerReply, repliedAt: $repliedAt, createdAt: $createdAt, resourceId: $resourceId, resourceName: $resourceName, resourceCode: $resourceCode, helpfulCount: $helpfulCount, userHasReacted: $userHasReacted)';
}


}

/// @nodoc
abstract mixin class $WorkspaceReviewItemCopyWith<$Res>  {
  factory $WorkspaceReviewItemCopyWith(WorkspaceReviewItem value, $Res Function(WorkspaceReviewItem) _then) = _$WorkspaceReviewItemCopyWithImpl;
@useResult
$Res call({
 int id, String authorName, String? avatarUrl, int rating, String? content, Map<String, int> dimensionRatings, List<String> photoUrls, String? organizerReply, String? repliedAt, String? createdAt, int? resourceId, String? resourceName, String? resourceCode, int helpfulCount, bool userHasReacted
});




}
/// @nodoc
class _$WorkspaceReviewItemCopyWithImpl<$Res>
    implements $WorkspaceReviewItemCopyWith<$Res> {
  _$WorkspaceReviewItemCopyWithImpl(this._self, this._then);

  final WorkspaceReviewItem _self;
  final $Res Function(WorkspaceReviewItem) _then;

/// Create a copy of WorkspaceReviewItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? authorName = null,Object? avatarUrl = freezed,Object? rating = null,Object? content = freezed,Object? dimensionRatings = null,Object? photoUrls = null,Object? organizerReply = freezed,Object? repliedAt = freezed,Object? createdAt = freezed,Object? resourceId = freezed,Object? resourceName = freezed,Object? resourceCode = freezed,Object? helpfulCount = null,Object? userHasReacted = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,authorName: null == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,dimensionRatings: null == dimensionRatings ? _self.dimensionRatings : dimensionRatings // ignore: cast_nullable_to_non_nullable
as Map<String, int>,photoUrls: null == photoUrls ? _self.photoUrls : photoUrls // ignore: cast_nullable_to_non_nullable
as List<String>,organizerReply: freezed == organizerReply ? _self.organizerReply : organizerReply // ignore: cast_nullable_to_non_nullable
as String?,repliedAt: freezed == repliedAt ? _self.repliedAt : repliedAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,resourceId: freezed == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as int?,resourceName: freezed == resourceName ? _self.resourceName : resourceName // ignore: cast_nullable_to_non_nullable
as String?,resourceCode: freezed == resourceCode ? _self.resourceCode : resourceCode // ignore: cast_nullable_to_non_nullable
as String?,helpfulCount: null == helpfulCount ? _self.helpfulCount : helpfulCount // ignore: cast_nullable_to_non_nullable
as int,userHasReacted: null == userHasReacted ? _self.userHasReacted : userHasReacted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkspaceReviewItem].
extension WorkspaceReviewItemPatterns on WorkspaceReviewItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceReviewItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceReviewItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceReviewItem value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceReviewItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceReviewItem value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceReviewItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String authorName,  String? avatarUrl,  int rating,  String? content,  Map<String, int> dimensionRatings,  List<String> photoUrls,  String? organizerReply,  String? repliedAt,  String? createdAt,  int? resourceId,  String? resourceName,  String? resourceCode,  int helpfulCount,  bool userHasReacted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceReviewItem() when $default != null:
return $default(_that.id,_that.authorName,_that.avatarUrl,_that.rating,_that.content,_that.dimensionRatings,_that.photoUrls,_that.organizerReply,_that.repliedAt,_that.createdAt,_that.resourceId,_that.resourceName,_that.resourceCode,_that.helpfulCount,_that.userHasReacted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String authorName,  String? avatarUrl,  int rating,  String? content,  Map<String, int> dimensionRatings,  List<String> photoUrls,  String? organizerReply,  String? repliedAt,  String? createdAt,  int? resourceId,  String? resourceName,  String? resourceCode,  int helpfulCount,  bool userHasReacted)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceReviewItem():
return $default(_that.id,_that.authorName,_that.avatarUrl,_that.rating,_that.content,_that.dimensionRatings,_that.photoUrls,_that.organizerReply,_that.repliedAt,_that.createdAt,_that.resourceId,_that.resourceName,_that.resourceCode,_that.helpfulCount,_that.userHasReacted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String authorName,  String? avatarUrl,  int rating,  String? content,  Map<String, int> dimensionRatings,  List<String> photoUrls,  String? organizerReply,  String? repliedAt,  String? createdAt,  int? resourceId,  String? resourceName,  String? resourceCode,  int helpfulCount,  bool userHasReacted)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceReviewItem() when $default != null:
return $default(_that.id,_that.authorName,_that.avatarUrl,_that.rating,_that.content,_that.dimensionRatings,_that.photoUrls,_that.organizerReply,_that.repliedAt,_that.createdAt,_that.resourceId,_that.resourceName,_that.resourceCode,_that.helpfulCount,_that.userHasReacted);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceReviewItem implements WorkspaceReviewItem {
  const _WorkspaceReviewItem({required this.id, required this.authorName, this.avatarUrl, required this.rating, this.content, final  Map<String, int> dimensionRatings = const <String, int>{}, final  List<String> photoUrls = const <String>[], this.organizerReply, this.repliedAt, this.createdAt, this.resourceId, this.resourceName, this.resourceCode, this.helpfulCount = 0, this.userHasReacted = false}): _dimensionRatings = dimensionRatings,_photoUrls = photoUrls;
  

@override final  int id;
@override final  String authorName;
@override final  String? avatarUrl;
@override final  int rating;
@override final  String? content;
 final  Map<String, int> _dimensionRatings;
@override@JsonKey() Map<String, int> get dimensionRatings {
  if (_dimensionRatings is EqualUnmodifiableMapView) return _dimensionRatings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_dimensionRatings);
}

 final  List<String> _photoUrls;
@override@JsonKey() List<String> get photoUrls {
  if (_photoUrls is EqualUnmodifiableListView) return _photoUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photoUrls);
}

@override final  String? organizerReply;
@override final  String? repliedAt;
@override final  String? createdAt;
@override final  int? resourceId;
@override final  String? resourceName;
@override final  String? resourceCode;
@override@JsonKey() final  int helpfulCount;
@override@JsonKey() final  bool userHasReacted;

/// Create a copy of WorkspaceReviewItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceReviewItemCopyWith<_WorkspaceReviewItem> get copyWith => __$WorkspaceReviewItemCopyWithImpl<_WorkspaceReviewItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceReviewItem&&(identical(other.id, id) || other.id == id)&&(identical(other.authorName, authorName) || other.authorName == authorName)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.content, content) || other.content == content)&&const DeepCollectionEquality().equals(other._dimensionRatings, _dimensionRatings)&&const DeepCollectionEquality().equals(other._photoUrls, _photoUrls)&&(identical(other.organizerReply, organizerReply) || other.organizerReply == organizerReply)&&(identical(other.repliedAt, repliedAt) || other.repliedAt == repliedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.resourceName, resourceName) || other.resourceName == resourceName)&&(identical(other.resourceCode, resourceCode) || other.resourceCode == resourceCode)&&(identical(other.helpfulCount, helpfulCount) || other.helpfulCount == helpfulCount)&&(identical(other.userHasReacted, userHasReacted) || other.userHasReacted == userHasReacted));
}


@override
int get hashCode => Object.hash(runtimeType,id,authorName,avatarUrl,rating,content,const DeepCollectionEquality().hash(_dimensionRatings),const DeepCollectionEquality().hash(_photoUrls),organizerReply,repliedAt,createdAt,resourceId,resourceName,resourceCode,helpfulCount,userHasReacted);

@override
String toString() {
  return 'WorkspaceReviewItem(id: $id, authorName: $authorName, avatarUrl: $avatarUrl, rating: $rating, content: $content, dimensionRatings: $dimensionRatings, photoUrls: $photoUrls, organizerReply: $organizerReply, repliedAt: $repliedAt, createdAt: $createdAt, resourceId: $resourceId, resourceName: $resourceName, resourceCode: $resourceCode, helpfulCount: $helpfulCount, userHasReacted: $userHasReacted)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceReviewItemCopyWith<$Res> implements $WorkspaceReviewItemCopyWith<$Res> {
  factory _$WorkspaceReviewItemCopyWith(_WorkspaceReviewItem value, $Res Function(_WorkspaceReviewItem) _then) = __$WorkspaceReviewItemCopyWithImpl;
@override @useResult
$Res call({
 int id, String authorName, String? avatarUrl, int rating, String? content, Map<String, int> dimensionRatings, List<String> photoUrls, String? organizerReply, String? repliedAt, String? createdAt, int? resourceId, String? resourceName, String? resourceCode, int helpfulCount, bool userHasReacted
});




}
/// @nodoc
class __$WorkspaceReviewItemCopyWithImpl<$Res>
    implements _$WorkspaceReviewItemCopyWith<$Res> {
  __$WorkspaceReviewItemCopyWithImpl(this._self, this._then);

  final _WorkspaceReviewItem _self;
  final $Res Function(_WorkspaceReviewItem) _then;

/// Create a copy of WorkspaceReviewItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? authorName = null,Object? avatarUrl = freezed,Object? rating = null,Object? content = freezed,Object? dimensionRatings = null,Object? photoUrls = null,Object? organizerReply = freezed,Object? repliedAt = freezed,Object? createdAt = freezed,Object? resourceId = freezed,Object? resourceName = freezed,Object? resourceCode = freezed,Object? helpfulCount = null,Object? userHasReacted = null,}) {
  return _then(_WorkspaceReviewItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,authorName: null == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,dimensionRatings: null == dimensionRatings ? _self._dimensionRatings : dimensionRatings // ignore: cast_nullable_to_non_nullable
as Map<String, int>,photoUrls: null == photoUrls ? _self._photoUrls : photoUrls // ignore: cast_nullable_to_non_nullable
as List<String>,organizerReply: freezed == organizerReply ? _self.organizerReply : organizerReply // ignore: cast_nullable_to_non_nullable
as String?,repliedAt: freezed == repliedAt ? _self.repliedAt : repliedAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,resourceId: freezed == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as int?,resourceName: freezed == resourceName ? _self.resourceName : resourceName // ignore: cast_nullable_to_non_nullable
as String?,resourceCode: freezed == resourceCode ? _self.resourceCode : resourceCode // ignore: cast_nullable_to_non_nullable
as String?,helpfulCount: null == helpfulCount ? _self.helpfulCount : helpfulCount // ignore: cast_nullable_to_non_nullable
as int,userHasReacted: null == userHasReacted ? _self.userHasReacted : userHasReacted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$WorkspaceReviewsSummary {

 double get averageRating; int get totalReviews; Map<String, double> get dimensionAverages; List<WorkspaceReviewItem> get reviews;
/// Create a copy of WorkspaceReviewsSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceReviewsSummaryCopyWith<WorkspaceReviewsSummary> get copyWith => _$WorkspaceReviewsSummaryCopyWithImpl<WorkspaceReviewsSummary>(this as WorkspaceReviewsSummary, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceReviewsSummary&&(identical(other.averageRating, averageRating) || other.averageRating == averageRating)&&(identical(other.totalReviews, totalReviews) || other.totalReviews == totalReviews)&&const DeepCollectionEquality().equals(other.dimensionAverages, dimensionAverages)&&const DeepCollectionEquality().equals(other.reviews, reviews));
}


@override
int get hashCode => Object.hash(runtimeType,averageRating,totalReviews,const DeepCollectionEquality().hash(dimensionAverages),const DeepCollectionEquality().hash(reviews));

@override
String toString() {
  return 'WorkspaceReviewsSummary(averageRating: $averageRating, totalReviews: $totalReviews, dimensionAverages: $dimensionAverages, reviews: $reviews)';
}


}

/// @nodoc
abstract mixin class $WorkspaceReviewsSummaryCopyWith<$Res>  {
  factory $WorkspaceReviewsSummaryCopyWith(WorkspaceReviewsSummary value, $Res Function(WorkspaceReviewsSummary) _then) = _$WorkspaceReviewsSummaryCopyWithImpl;
@useResult
$Res call({
 double averageRating, int totalReviews, Map<String, double> dimensionAverages, List<WorkspaceReviewItem> reviews
});




}
/// @nodoc
class _$WorkspaceReviewsSummaryCopyWithImpl<$Res>
    implements $WorkspaceReviewsSummaryCopyWith<$Res> {
  _$WorkspaceReviewsSummaryCopyWithImpl(this._self, this._then);

  final WorkspaceReviewsSummary _self;
  final $Res Function(WorkspaceReviewsSummary) _then;

/// Create a copy of WorkspaceReviewsSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? averageRating = null,Object? totalReviews = null,Object? dimensionAverages = null,Object? reviews = null,}) {
  return _then(_self.copyWith(
averageRating: null == averageRating ? _self.averageRating : averageRating // ignore: cast_nullable_to_non_nullable
as double,totalReviews: null == totalReviews ? _self.totalReviews : totalReviews // ignore: cast_nullable_to_non_nullable
as int,dimensionAverages: null == dimensionAverages ? _self.dimensionAverages : dimensionAverages // ignore: cast_nullable_to_non_nullable
as Map<String, double>,reviews: null == reviews ? _self.reviews : reviews // ignore: cast_nullable_to_non_nullable
as List<WorkspaceReviewItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkspaceReviewsSummary].
extension WorkspaceReviewsSummaryPatterns on WorkspaceReviewsSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceReviewsSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceReviewsSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceReviewsSummary value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceReviewsSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceReviewsSummary value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceReviewsSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double averageRating,  int totalReviews,  Map<String, double> dimensionAverages,  List<WorkspaceReviewItem> reviews)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceReviewsSummary() when $default != null:
return $default(_that.averageRating,_that.totalReviews,_that.dimensionAverages,_that.reviews);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double averageRating,  int totalReviews,  Map<String, double> dimensionAverages,  List<WorkspaceReviewItem> reviews)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceReviewsSummary():
return $default(_that.averageRating,_that.totalReviews,_that.dimensionAverages,_that.reviews);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double averageRating,  int totalReviews,  Map<String, double> dimensionAverages,  List<WorkspaceReviewItem> reviews)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceReviewsSummary() when $default != null:
return $default(_that.averageRating,_that.totalReviews,_that.dimensionAverages,_that.reviews);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceReviewsSummary implements WorkspaceReviewsSummary {
  const _WorkspaceReviewsSummary({this.averageRating = 0, this.totalReviews = 0, final  Map<String, double> dimensionAverages = const <String, double>{}, final  List<WorkspaceReviewItem> reviews = const <WorkspaceReviewItem>[]}): _dimensionAverages = dimensionAverages,_reviews = reviews;
  

@override@JsonKey() final  double averageRating;
@override@JsonKey() final  int totalReviews;
 final  Map<String, double> _dimensionAverages;
@override@JsonKey() Map<String, double> get dimensionAverages {
  if (_dimensionAverages is EqualUnmodifiableMapView) return _dimensionAverages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_dimensionAverages);
}

 final  List<WorkspaceReviewItem> _reviews;
@override@JsonKey() List<WorkspaceReviewItem> get reviews {
  if (_reviews is EqualUnmodifiableListView) return _reviews;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reviews);
}


/// Create a copy of WorkspaceReviewsSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceReviewsSummaryCopyWith<_WorkspaceReviewsSummary> get copyWith => __$WorkspaceReviewsSummaryCopyWithImpl<_WorkspaceReviewsSummary>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceReviewsSummary&&(identical(other.averageRating, averageRating) || other.averageRating == averageRating)&&(identical(other.totalReviews, totalReviews) || other.totalReviews == totalReviews)&&const DeepCollectionEquality().equals(other._dimensionAverages, _dimensionAverages)&&const DeepCollectionEquality().equals(other._reviews, _reviews));
}


@override
int get hashCode => Object.hash(runtimeType,averageRating,totalReviews,const DeepCollectionEquality().hash(_dimensionAverages),const DeepCollectionEquality().hash(_reviews));

@override
String toString() {
  return 'WorkspaceReviewsSummary(averageRating: $averageRating, totalReviews: $totalReviews, dimensionAverages: $dimensionAverages, reviews: $reviews)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceReviewsSummaryCopyWith<$Res> implements $WorkspaceReviewsSummaryCopyWith<$Res> {
  factory _$WorkspaceReviewsSummaryCopyWith(_WorkspaceReviewsSummary value, $Res Function(_WorkspaceReviewsSummary) _then) = __$WorkspaceReviewsSummaryCopyWithImpl;
@override @useResult
$Res call({
 double averageRating, int totalReviews, Map<String, double> dimensionAverages, List<WorkspaceReviewItem> reviews
});




}
/// @nodoc
class __$WorkspaceReviewsSummaryCopyWithImpl<$Res>
    implements _$WorkspaceReviewsSummaryCopyWith<$Res> {
  __$WorkspaceReviewsSummaryCopyWithImpl(this._self, this._then);

  final _WorkspaceReviewsSummary _self;
  final $Res Function(_WorkspaceReviewsSummary) _then;

/// Create a copy of WorkspaceReviewsSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? averageRating = null,Object? totalReviews = null,Object? dimensionAverages = null,Object? reviews = null,}) {
  return _then(_WorkspaceReviewsSummary(
averageRating: null == averageRating ? _self.averageRating : averageRating // ignore: cast_nullable_to_non_nullable
as double,totalReviews: null == totalReviews ? _self.totalReviews : totalReviews // ignore: cast_nullable_to_non_nullable
as int,dimensionAverages: null == dimensionAverages ? _self._dimensionAverages : dimensionAverages // ignore: cast_nullable_to_non_nullable
as Map<String, double>,reviews: null == reviews ? _self._reviews : reviews // ignore: cast_nullable_to_non_nullable
as List<WorkspaceReviewItem>,
  ));
}


}

/// @nodoc
mixin _$WorkspacePersonalPreferences {

 List<String> get districts; List<int> get amenityIds; double? get budgetMin; double? get budgetMax; String? get resourceCategory; String? get noiseLevel; String? get purpose;
/// Create a copy of WorkspacePersonalPreferences
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspacePersonalPreferencesCopyWith<WorkspacePersonalPreferences> get copyWith => _$WorkspacePersonalPreferencesCopyWithImpl<WorkspacePersonalPreferences>(this as WorkspacePersonalPreferences, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspacePersonalPreferences&&const DeepCollectionEquality().equals(other.districts, districts)&&const DeepCollectionEquality().equals(other.amenityIds, amenityIds)&&(identical(other.budgetMin, budgetMin) || other.budgetMin == budgetMin)&&(identical(other.budgetMax, budgetMax) || other.budgetMax == budgetMax)&&(identical(other.resourceCategory, resourceCategory) || other.resourceCategory == resourceCategory)&&(identical(other.noiseLevel, noiseLevel) || other.noiseLevel == noiseLevel)&&(identical(other.purpose, purpose) || other.purpose == purpose));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(districts),const DeepCollectionEquality().hash(amenityIds),budgetMin,budgetMax,resourceCategory,noiseLevel,purpose);

@override
String toString() {
  return 'WorkspacePersonalPreferences(districts: $districts, amenityIds: $amenityIds, budgetMin: $budgetMin, budgetMax: $budgetMax, resourceCategory: $resourceCategory, noiseLevel: $noiseLevel, purpose: $purpose)';
}


}

/// @nodoc
abstract mixin class $WorkspacePersonalPreferencesCopyWith<$Res>  {
  factory $WorkspacePersonalPreferencesCopyWith(WorkspacePersonalPreferences value, $Res Function(WorkspacePersonalPreferences) _then) = _$WorkspacePersonalPreferencesCopyWithImpl;
@useResult
$Res call({
 List<String> districts, List<int> amenityIds, double? budgetMin, double? budgetMax, String? resourceCategory, String? noiseLevel, String? purpose
});




}
/// @nodoc
class _$WorkspacePersonalPreferencesCopyWithImpl<$Res>
    implements $WorkspacePersonalPreferencesCopyWith<$Res> {
  _$WorkspacePersonalPreferencesCopyWithImpl(this._self, this._then);

  final WorkspacePersonalPreferences _self;
  final $Res Function(WorkspacePersonalPreferences) _then;

/// Create a copy of WorkspacePersonalPreferences
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? districts = null,Object? amenityIds = null,Object? budgetMin = freezed,Object? budgetMax = freezed,Object? resourceCategory = freezed,Object? noiseLevel = freezed,Object? purpose = freezed,}) {
  return _then(_self.copyWith(
districts: null == districts ? _self.districts : districts // ignore: cast_nullable_to_non_nullable
as List<String>,amenityIds: null == amenityIds ? _self.amenityIds : amenityIds // ignore: cast_nullable_to_non_nullable
as List<int>,budgetMin: freezed == budgetMin ? _self.budgetMin : budgetMin // ignore: cast_nullable_to_non_nullable
as double?,budgetMax: freezed == budgetMax ? _self.budgetMax : budgetMax // ignore: cast_nullable_to_non_nullable
as double?,resourceCategory: freezed == resourceCategory ? _self.resourceCategory : resourceCategory // ignore: cast_nullable_to_non_nullable
as String?,noiseLevel: freezed == noiseLevel ? _self.noiseLevel : noiseLevel // ignore: cast_nullable_to_non_nullable
as String?,purpose: freezed == purpose ? _self.purpose : purpose // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkspacePersonalPreferences].
extension WorkspacePersonalPreferencesPatterns on WorkspacePersonalPreferences {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspacePersonalPreferences value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspacePersonalPreferences() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspacePersonalPreferences value)  $default,){
final _that = this;
switch (_that) {
case _WorkspacePersonalPreferences():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspacePersonalPreferences value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspacePersonalPreferences() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> districts,  List<int> amenityIds,  double? budgetMin,  double? budgetMax,  String? resourceCategory,  String? noiseLevel,  String? purpose)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspacePersonalPreferences() when $default != null:
return $default(_that.districts,_that.amenityIds,_that.budgetMin,_that.budgetMax,_that.resourceCategory,_that.noiseLevel,_that.purpose);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> districts,  List<int> amenityIds,  double? budgetMin,  double? budgetMax,  String? resourceCategory,  String? noiseLevel,  String? purpose)  $default,) {final _that = this;
switch (_that) {
case _WorkspacePersonalPreferences():
return $default(_that.districts,_that.amenityIds,_that.budgetMin,_that.budgetMax,_that.resourceCategory,_that.noiseLevel,_that.purpose);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> districts,  List<int> amenityIds,  double? budgetMin,  double? budgetMax,  String? resourceCategory,  String? noiseLevel,  String? purpose)?  $default,) {final _that = this;
switch (_that) {
case _WorkspacePersonalPreferences() when $default != null:
return $default(_that.districts,_that.amenityIds,_that.budgetMin,_that.budgetMax,_that.resourceCategory,_that.noiseLevel,_that.purpose);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspacePersonalPreferences implements WorkspacePersonalPreferences {
  const _WorkspacePersonalPreferences({final  List<String> districts = const <String>[], final  List<int> amenityIds = const <int>[], this.budgetMin, this.budgetMax, this.resourceCategory, this.noiseLevel, this.purpose}): _districts = districts,_amenityIds = amenityIds;
  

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
@override final  String? resourceCategory;
@override final  String? noiseLevel;
@override final  String? purpose;

/// Create a copy of WorkspacePersonalPreferences
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspacePersonalPreferencesCopyWith<_WorkspacePersonalPreferences> get copyWith => __$WorkspacePersonalPreferencesCopyWithImpl<_WorkspacePersonalPreferences>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspacePersonalPreferences&&const DeepCollectionEquality().equals(other._districts, _districts)&&const DeepCollectionEquality().equals(other._amenityIds, _amenityIds)&&(identical(other.budgetMin, budgetMin) || other.budgetMin == budgetMin)&&(identical(other.budgetMax, budgetMax) || other.budgetMax == budgetMax)&&(identical(other.resourceCategory, resourceCategory) || other.resourceCategory == resourceCategory)&&(identical(other.noiseLevel, noiseLevel) || other.noiseLevel == noiseLevel)&&(identical(other.purpose, purpose) || other.purpose == purpose));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_districts),const DeepCollectionEquality().hash(_amenityIds),budgetMin,budgetMax,resourceCategory,noiseLevel,purpose);

@override
String toString() {
  return 'WorkspacePersonalPreferences(districts: $districts, amenityIds: $amenityIds, budgetMin: $budgetMin, budgetMax: $budgetMax, resourceCategory: $resourceCategory, noiseLevel: $noiseLevel, purpose: $purpose)';
}


}

/// @nodoc
abstract mixin class _$WorkspacePersonalPreferencesCopyWith<$Res> implements $WorkspacePersonalPreferencesCopyWith<$Res> {
  factory _$WorkspacePersonalPreferencesCopyWith(_WorkspacePersonalPreferences value, $Res Function(_WorkspacePersonalPreferences) _then) = __$WorkspacePersonalPreferencesCopyWithImpl;
@override @useResult
$Res call({
 List<String> districts, List<int> amenityIds, double? budgetMin, double? budgetMax, String? resourceCategory, String? noiseLevel, String? purpose
});




}
/// @nodoc
class __$WorkspacePersonalPreferencesCopyWithImpl<$Res>
    implements _$WorkspacePersonalPreferencesCopyWith<$Res> {
  __$WorkspacePersonalPreferencesCopyWithImpl(this._self, this._then);

  final _WorkspacePersonalPreferences _self;
  final $Res Function(_WorkspacePersonalPreferences) _then;

/// Create a copy of WorkspacePersonalPreferences
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? districts = null,Object? amenityIds = null,Object? budgetMin = freezed,Object? budgetMax = freezed,Object? resourceCategory = freezed,Object? noiseLevel = freezed,Object? purpose = freezed,}) {
  return _then(_WorkspacePersonalPreferences(
districts: null == districts ? _self._districts : districts // ignore: cast_nullable_to_non_nullable
as List<String>,amenityIds: null == amenityIds ? _self._amenityIds : amenityIds // ignore: cast_nullable_to_non_nullable
as List<int>,budgetMin: freezed == budgetMin ? _self.budgetMin : budgetMin // ignore: cast_nullable_to_non_nullable
as double?,budgetMax: freezed == budgetMax ? _self.budgetMax : budgetMax // ignore: cast_nullable_to_non_nullable
as double?,resourceCategory: freezed == resourceCategory ? _self.resourceCategory : resourceCategory // ignore: cast_nullable_to_non_nullable
as String?,noiseLevel: freezed == noiseLevel ? _self.noiseLevel : noiseLevel // ignore: cast_nullable_to_non_nullable
as String?,purpose: freezed == purpose ? _self.purpose : purpose // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
