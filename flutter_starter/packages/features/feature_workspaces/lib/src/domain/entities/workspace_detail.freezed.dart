// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workspace_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WorkspaceOperatingHour {

 String? get id; int get dayOfWeek; String? get openTime; String? get closeTime; bool get isClosed; bool get is24Hours; bool get closesNextDay;
/// Create a copy of WorkspaceOperatingHour
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceOperatingHourCopyWith<WorkspaceOperatingHour> get copyWith => _$WorkspaceOperatingHourCopyWithImpl<WorkspaceOperatingHour>(this as WorkspaceOperatingHour, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceOperatingHour&&(identical(other.id, id) || other.id == id)&&(identical(other.dayOfWeek, dayOfWeek) || other.dayOfWeek == dayOfWeek)&&(identical(other.openTime, openTime) || other.openTime == openTime)&&(identical(other.closeTime, closeTime) || other.closeTime == closeTime)&&(identical(other.isClosed, isClosed) || other.isClosed == isClosed)&&(identical(other.is24Hours, is24Hours) || other.is24Hours == is24Hours)&&(identical(other.closesNextDay, closesNextDay) || other.closesNextDay == closesNextDay));
}


@override
int get hashCode => Object.hash(runtimeType,id,dayOfWeek,openTime,closeTime,isClosed,is24Hours,closesNextDay);

@override
String toString() {
  return 'WorkspaceOperatingHour(id: $id, dayOfWeek: $dayOfWeek, openTime: $openTime, closeTime: $closeTime, isClosed: $isClosed, is24Hours: $is24Hours, closesNextDay: $closesNextDay)';
}


}

/// @nodoc
abstract mixin class $WorkspaceOperatingHourCopyWith<$Res>  {
  factory $WorkspaceOperatingHourCopyWith(WorkspaceOperatingHour value, $Res Function(WorkspaceOperatingHour) _then) = _$WorkspaceOperatingHourCopyWithImpl;
@useResult
$Res call({
 String? id, int dayOfWeek, String? openTime, String? closeTime, bool isClosed, bool is24Hours, bool closesNextDay
});




}
/// @nodoc
class _$WorkspaceOperatingHourCopyWithImpl<$Res>
    implements $WorkspaceOperatingHourCopyWith<$Res> {
  _$WorkspaceOperatingHourCopyWithImpl(this._self, this._then);

  final WorkspaceOperatingHour _self;
  final $Res Function(WorkspaceOperatingHour) _then;

/// Create a copy of WorkspaceOperatingHour
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? dayOfWeek = null,Object? openTime = freezed,Object? closeTime = freezed,Object? isClosed = null,Object? is24Hours = null,Object? closesNextDay = null,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,dayOfWeek: null == dayOfWeek ? _self.dayOfWeek : dayOfWeek // ignore: cast_nullable_to_non_nullable
as int,openTime: freezed == openTime ? _self.openTime : openTime // ignore: cast_nullable_to_non_nullable
as String?,closeTime: freezed == closeTime ? _self.closeTime : closeTime // ignore: cast_nullable_to_non_nullable
as String?,isClosed: null == isClosed ? _self.isClosed : isClosed // ignore: cast_nullable_to_non_nullable
as bool,is24Hours: null == is24Hours ? _self.is24Hours : is24Hours // ignore: cast_nullable_to_non_nullable
as bool,closesNextDay: null == closesNextDay ? _self.closesNextDay : closesNextDay // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkspaceOperatingHour].
extension WorkspaceOperatingHourPatterns on WorkspaceOperatingHour {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceOperatingHour value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceOperatingHour() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceOperatingHour value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceOperatingHour():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceOperatingHour value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceOperatingHour() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  int dayOfWeek,  String? openTime,  String? closeTime,  bool isClosed,  bool is24Hours,  bool closesNextDay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceOperatingHour() when $default != null:
return $default(_that.id,_that.dayOfWeek,_that.openTime,_that.closeTime,_that.isClosed,_that.is24Hours,_that.closesNextDay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  int dayOfWeek,  String? openTime,  String? closeTime,  bool isClosed,  bool is24Hours,  bool closesNextDay)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceOperatingHour():
return $default(_that.id,_that.dayOfWeek,_that.openTime,_that.closeTime,_that.isClosed,_that.is24Hours,_that.closesNextDay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  int dayOfWeek,  String? openTime,  String? closeTime,  bool isClosed,  bool is24Hours,  bool closesNextDay)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceOperatingHour() when $default != null:
return $default(_that.id,_that.dayOfWeek,_that.openTime,_that.closeTime,_that.isClosed,_that.is24Hours,_that.closesNextDay);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceOperatingHour implements WorkspaceOperatingHour {
  const _WorkspaceOperatingHour({this.id, required this.dayOfWeek, this.openTime, this.closeTime, this.isClosed = false, this.is24Hours = false, this.closesNextDay = false});
  

@override final  String? id;
@override final  int dayOfWeek;
@override final  String? openTime;
@override final  String? closeTime;
@override@JsonKey() final  bool isClosed;
@override@JsonKey() final  bool is24Hours;
@override@JsonKey() final  bool closesNextDay;

/// Create a copy of WorkspaceOperatingHour
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceOperatingHourCopyWith<_WorkspaceOperatingHour> get copyWith => __$WorkspaceOperatingHourCopyWithImpl<_WorkspaceOperatingHour>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceOperatingHour&&(identical(other.id, id) || other.id == id)&&(identical(other.dayOfWeek, dayOfWeek) || other.dayOfWeek == dayOfWeek)&&(identical(other.openTime, openTime) || other.openTime == openTime)&&(identical(other.closeTime, closeTime) || other.closeTime == closeTime)&&(identical(other.isClosed, isClosed) || other.isClosed == isClosed)&&(identical(other.is24Hours, is24Hours) || other.is24Hours == is24Hours)&&(identical(other.closesNextDay, closesNextDay) || other.closesNextDay == closesNextDay));
}


@override
int get hashCode => Object.hash(runtimeType,id,dayOfWeek,openTime,closeTime,isClosed,is24Hours,closesNextDay);

@override
String toString() {
  return 'WorkspaceOperatingHour(id: $id, dayOfWeek: $dayOfWeek, openTime: $openTime, closeTime: $closeTime, isClosed: $isClosed, is24Hours: $is24Hours, closesNextDay: $closesNextDay)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceOperatingHourCopyWith<$Res> implements $WorkspaceOperatingHourCopyWith<$Res> {
  factory _$WorkspaceOperatingHourCopyWith(_WorkspaceOperatingHour value, $Res Function(_WorkspaceOperatingHour) _then) = __$WorkspaceOperatingHourCopyWithImpl;
@override @useResult
$Res call({
 String? id, int dayOfWeek, String? openTime, String? closeTime, bool isClosed, bool is24Hours, bool closesNextDay
});




}
/// @nodoc
class __$WorkspaceOperatingHourCopyWithImpl<$Res>
    implements _$WorkspaceOperatingHourCopyWith<$Res> {
  __$WorkspaceOperatingHourCopyWithImpl(this._self, this._then);

  final _WorkspaceOperatingHour _self;
  final $Res Function(_WorkspaceOperatingHour) _then;

/// Create a copy of WorkspaceOperatingHour
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? dayOfWeek = null,Object? openTime = freezed,Object? closeTime = freezed,Object? isClosed = null,Object? is24Hours = null,Object? closesNextDay = null,}) {
  return _then(_WorkspaceOperatingHour(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,dayOfWeek: null == dayOfWeek ? _self.dayOfWeek : dayOfWeek // ignore: cast_nullable_to_non_nullable
as int,openTime: freezed == openTime ? _self.openTime : openTime // ignore: cast_nullable_to_non_nullable
as String?,closeTime: freezed == closeTime ? _self.closeTime : closeTime // ignore: cast_nullable_to_non_nullable
as String?,isClosed: null == isClosed ? _self.isClosed : isClosed // ignore: cast_nullable_to_non_nullable
as bool,is24Hours: null == is24Hours ? _self.is24Hours : is24Hours // ignore: cast_nullable_to_non_nullable
as bool,closesNextDay: null == closesNextDay ? _self.closesNextDay : closesNextDay // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$CancellationRule {

 double get minHoursBeforeStart; double get refundPercent;
/// Create a copy of CancellationRule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CancellationRuleCopyWith<CancellationRule> get copyWith => _$CancellationRuleCopyWithImpl<CancellationRule>(this as CancellationRule, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CancellationRule&&(identical(other.minHoursBeforeStart, minHoursBeforeStart) || other.minHoursBeforeStart == minHoursBeforeStart)&&(identical(other.refundPercent, refundPercent) || other.refundPercent == refundPercent));
}


@override
int get hashCode => Object.hash(runtimeType,minHoursBeforeStart,refundPercent);

@override
String toString() {
  return 'CancellationRule(minHoursBeforeStart: $minHoursBeforeStart, refundPercent: $refundPercent)';
}


}

/// @nodoc
abstract mixin class $CancellationRuleCopyWith<$Res>  {
  factory $CancellationRuleCopyWith(CancellationRule value, $Res Function(CancellationRule) _then) = _$CancellationRuleCopyWithImpl;
@useResult
$Res call({
 double minHoursBeforeStart, double refundPercent
});




}
/// @nodoc
class _$CancellationRuleCopyWithImpl<$Res>
    implements $CancellationRuleCopyWith<$Res> {
  _$CancellationRuleCopyWithImpl(this._self, this._then);

  final CancellationRule _self;
  final $Res Function(CancellationRule) _then;

/// Create a copy of CancellationRule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? minHoursBeforeStart = null,Object? refundPercent = null,}) {
  return _then(_self.copyWith(
minHoursBeforeStart: null == minHoursBeforeStart ? _self.minHoursBeforeStart : minHoursBeforeStart // ignore: cast_nullable_to_non_nullable
as double,refundPercent: null == refundPercent ? _self.refundPercent : refundPercent // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [CancellationRule].
extension CancellationRulePatterns on CancellationRule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CancellationRule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CancellationRule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CancellationRule value)  $default,){
final _that = this;
switch (_that) {
case _CancellationRule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CancellationRule value)?  $default,){
final _that = this;
switch (_that) {
case _CancellationRule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double minHoursBeforeStart,  double refundPercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CancellationRule() when $default != null:
return $default(_that.minHoursBeforeStart,_that.refundPercent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double minHoursBeforeStart,  double refundPercent)  $default,) {final _that = this;
switch (_that) {
case _CancellationRule():
return $default(_that.minHoursBeforeStart,_that.refundPercent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double minHoursBeforeStart,  double refundPercent)?  $default,) {final _that = this;
switch (_that) {
case _CancellationRule() when $default != null:
return $default(_that.minHoursBeforeStart,_that.refundPercent);case _:
  return null;

}
}

}

/// @nodoc


class _CancellationRule implements CancellationRule {
  const _CancellationRule({required this.minHoursBeforeStart, required this.refundPercent});
  

@override final  double minHoursBeforeStart;
@override final  double refundPercent;

/// Create a copy of CancellationRule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CancellationRuleCopyWith<_CancellationRule> get copyWith => __$CancellationRuleCopyWithImpl<_CancellationRule>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CancellationRule&&(identical(other.minHoursBeforeStart, minHoursBeforeStart) || other.minHoursBeforeStart == minHoursBeforeStart)&&(identical(other.refundPercent, refundPercent) || other.refundPercent == refundPercent));
}


@override
int get hashCode => Object.hash(runtimeType,minHoursBeforeStart,refundPercent);

@override
String toString() {
  return 'CancellationRule(minHoursBeforeStart: $minHoursBeforeStart, refundPercent: $refundPercent)';
}


}

/// @nodoc
abstract mixin class _$CancellationRuleCopyWith<$Res> implements $CancellationRuleCopyWith<$Res> {
  factory _$CancellationRuleCopyWith(_CancellationRule value, $Res Function(_CancellationRule) _then) = __$CancellationRuleCopyWithImpl;
@override @useResult
$Res call({
 double minHoursBeforeStart, double refundPercent
});




}
/// @nodoc
class __$CancellationRuleCopyWithImpl<$Res>
    implements _$CancellationRuleCopyWith<$Res> {
  __$CancellationRuleCopyWithImpl(this._self, this._then);

  final _CancellationRule _self;
  final $Res Function(_CancellationRule) _then;

/// Create a copy of CancellationRule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? minHoursBeforeStart = null,Object? refundPercent = null,}) {
  return _then(_CancellationRule(
minHoursBeforeStart: null == minHoursBeforeStart ? _self.minHoursBeforeStart : minHoursBeforeStart // ignore: cast_nullable_to_non_nullable
as double,refundPercent: null == refundPercent ? _self.refundPercent : refundPercent // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$WorkspaceMediaItem {

 int get id; int get workspaceId; String get url; String get mediaType; bool get cover; int get displayOrder;
/// Create a copy of WorkspaceMediaItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceMediaItemCopyWith<WorkspaceMediaItem> get copyWith => _$WorkspaceMediaItemCopyWithImpl<WorkspaceMediaItem>(this as WorkspaceMediaItem, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceMediaItem&&(identical(other.id, id) || other.id == id)&&(identical(other.workspaceId, workspaceId) || other.workspaceId == workspaceId)&&(identical(other.url, url) || other.url == url)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.displayOrder, displayOrder) || other.displayOrder == displayOrder));
}


@override
int get hashCode => Object.hash(runtimeType,id,workspaceId,url,mediaType,cover,displayOrder);

@override
String toString() {
  return 'WorkspaceMediaItem(id: $id, workspaceId: $workspaceId, url: $url, mediaType: $mediaType, cover: $cover, displayOrder: $displayOrder)';
}


}

/// @nodoc
abstract mixin class $WorkspaceMediaItemCopyWith<$Res>  {
  factory $WorkspaceMediaItemCopyWith(WorkspaceMediaItem value, $Res Function(WorkspaceMediaItem) _then) = _$WorkspaceMediaItemCopyWithImpl;
@useResult
$Res call({
 int id, int workspaceId, String url, String mediaType, bool cover, int displayOrder
});




}
/// @nodoc
class _$WorkspaceMediaItemCopyWithImpl<$Res>
    implements $WorkspaceMediaItemCopyWith<$Res> {
  _$WorkspaceMediaItemCopyWithImpl(this._self, this._then);

  final WorkspaceMediaItem _self;
  final $Res Function(WorkspaceMediaItem) _then;

/// Create a copy of WorkspaceMediaItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? workspaceId = null,Object? url = null,Object? mediaType = null,Object? cover = null,Object? displayOrder = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,workspaceId: null == workspaceId ? _self.workspaceId : workspaceId // ignore: cast_nullable_to_non_nullable
as int,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,mediaType: null == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as bool,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkspaceMediaItem].
extension WorkspaceMediaItemPatterns on WorkspaceMediaItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceMediaItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceMediaItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceMediaItem value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceMediaItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceMediaItem value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceMediaItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int workspaceId,  String url,  String mediaType,  bool cover,  int displayOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceMediaItem() when $default != null:
return $default(_that.id,_that.workspaceId,_that.url,_that.mediaType,_that.cover,_that.displayOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int workspaceId,  String url,  String mediaType,  bool cover,  int displayOrder)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceMediaItem():
return $default(_that.id,_that.workspaceId,_that.url,_that.mediaType,_that.cover,_that.displayOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int workspaceId,  String url,  String mediaType,  bool cover,  int displayOrder)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceMediaItem() when $default != null:
return $default(_that.id,_that.workspaceId,_that.url,_that.mediaType,_that.cover,_that.displayOrder);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceMediaItem implements WorkspaceMediaItem {
  const _WorkspaceMediaItem({required this.id, required this.workspaceId, required this.url, this.mediaType = 'IMAGE', this.cover = false, this.displayOrder = 0});
  

@override final  int id;
@override final  int workspaceId;
@override final  String url;
@override@JsonKey() final  String mediaType;
@override@JsonKey() final  bool cover;
@override@JsonKey() final  int displayOrder;

/// Create a copy of WorkspaceMediaItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceMediaItemCopyWith<_WorkspaceMediaItem> get copyWith => __$WorkspaceMediaItemCopyWithImpl<_WorkspaceMediaItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceMediaItem&&(identical(other.id, id) || other.id == id)&&(identical(other.workspaceId, workspaceId) || other.workspaceId == workspaceId)&&(identical(other.url, url) || other.url == url)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.displayOrder, displayOrder) || other.displayOrder == displayOrder));
}


@override
int get hashCode => Object.hash(runtimeType,id,workspaceId,url,mediaType,cover,displayOrder);

@override
String toString() {
  return 'WorkspaceMediaItem(id: $id, workspaceId: $workspaceId, url: $url, mediaType: $mediaType, cover: $cover, displayOrder: $displayOrder)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceMediaItemCopyWith<$Res> implements $WorkspaceMediaItemCopyWith<$Res> {
  factory _$WorkspaceMediaItemCopyWith(_WorkspaceMediaItem value, $Res Function(_WorkspaceMediaItem) _then) = __$WorkspaceMediaItemCopyWithImpl;
@override @useResult
$Res call({
 int id, int workspaceId, String url, String mediaType, bool cover, int displayOrder
});




}
/// @nodoc
class __$WorkspaceMediaItemCopyWithImpl<$Res>
    implements _$WorkspaceMediaItemCopyWith<$Res> {
  __$WorkspaceMediaItemCopyWithImpl(this._self, this._then);

  final _WorkspaceMediaItem _self;
  final $Res Function(_WorkspaceMediaItem) _then;

/// Create a copy of WorkspaceMediaItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? workspaceId = null,Object? url = null,Object? mediaType = null,Object? cover = null,Object? displayOrder = null,}) {
  return _then(_WorkspaceMediaItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,workspaceId: null == workspaceId ? _self.workspaceId : workspaceId // ignore: cast_nullable_to_non_nullable
as int,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,mediaType: null == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as bool,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$WorkspaceAmenityItem {

 int get id; int get workspaceId; int get amenityId; String get name; AmenityCategoryType get category; String? get icon; String? get description; double? get addonPricePerHour; bool get isComplimentary;
/// Create a copy of WorkspaceAmenityItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceAmenityItemCopyWith<WorkspaceAmenityItem> get copyWith => _$WorkspaceAmenityItemCopyWithImpl<WorkspaceAmenityItem>(this as WorkspaceAmenityItem, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceAmenityItem&&(identical(other.id, id) || other.id == id)&&(identical(other.workspaceId, workspaceId) || other.workspaceId == workspaceId)&&(identical(other.amenityId, amenityId) || other.amenityId == amenityId)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.description, description) || other.description == description)&&(identical(other.addonPricePerHour, addonPricePerHour) || other.addonPricePerHour == addonPricePerHour)&&(identical(other.isComplimentary, isComplimentary) || other.isComplimentary == isComplimentary));
}


@override
int get hashCode => Object.hash(runtimeType,id,workspaceId,amenityId,name,category,icon,description,addonPricePerHour,isComplimentary);

@override
String toString() {
  return 'WorkspaceAmenityItem(id: $id, workspaceId: $workspaceId, amenityId: $amenityId, name: $name, category: $category, icon: $icon, description: $description, addonPricePerHour: $addonPricePerHour, isComplimentary: $isComplimentary)';
}


}

/// @nodoc
abstract mixin class $WorkspaceAmenityItemCopyWith<$Res>  {
  factory $WorkspaceAmenityItemCopyWith(WorkspaceAmenityItem value, $Res Function(WorkspaceAmenityItem) _then) = _$WorkspaceAmenityItemCopyWithImpl;
@useResult
$Res call({
 int id, int workspaceId, int amenityId, String name, AmenityCategoryType category, String? icon, String? description, double? addonPricePerHour, bool isComplimentary
});




}
/// @nodoc
class _$WorkspaceAmenityItemCopyWithImpl<$Res>
    implements $WorkspaceAmenityItemCopyWith<$Res> {
  _$WorkspaceAmenityItemCopyWithImpl(this._self, this._then);

  final WorkspaceAmenityItem _self;
  final $Res Function(WorkspaceAmenityItem) _then;

/// Create a copy of WorkspaceAmenityItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? workspaceId = null,Object? amenityId = null,Object? name = null,Object? category = null,Object? icon = freezed,Object? description = freezed,Object? addonPricePerHour = freezed,Object? isComplimentary = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,workspaceId: null == workspaceId ? _self.workspaceId : workspaceId // ignore: cast_nullable_to_non_nullable
as int,amenityId: null == amenityId ? _self.amenityId : amenityId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as AmenityCategoryType,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,addonPricePerHour: freezed == addonPricePerHour ? _self.addonPricePerHour : addonPricePerHour // ignore: cast_nullable_to_non_nullable
as double?,isComplimentary: null == isComplimentary ? _self.isComplimentary : isComplimentary // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkspaceAmenityItem].
extension WorkspaceAmenityItemPatterns on WorkspaceAmenityItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceAmenityItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceAmenityItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceAmenityItem value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceAmenityItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceAmenityItem value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceAmenityItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int workspaceId,  int amenityId,  String name,  AmenityCategoryType category,  String? icon,  String? description,  double? addonPricePerHour,  bool isComplimentary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceAmenityItem() when $default != null:
return $default(_that.id,_that.workspaceId,_that.amenityId,_that.name,_that.category,_that.icon,_that.description,_that.addonPricePerHour,_that.isComplimentary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int workspaceId,  int amenityId,  String name,  AmenityCategoryType category,  String? icon,  String? description,  double? addonPricePerHour,  bool isComplimentary)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceAmenityItem():
return $default(_that.id,_that.workspaceId,_that.amenityId,_that.name,_that.category,_that.icon,_that.description,_that.addonPricePerHour,_that.isComplimentary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int workspaceId,  int amenityId,  String name,  AmenityCategoryType category,  String? icon,  String? description,  double? addonPricePerHour,  bool isComplimentary)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceAmenityItem() when $default != null:
return $default(_that.id,_that.workspaceId,_that.amenityId,_that.name,_that.category,_that.icon,_that.description,_that.addonPricePerHour,_that.isComplimentary);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceAmenityItem implements WorkspaceAmenityItem {
  const _WorkspaceAmenityItem({required this.id, required this.workspaceId, required this.amenityId, required this.name, this.category = AmenityCategoryType.comfort, this.icon, this.description, this.addonPricePerHour, this.isComplimentary = true});
  

@override final  int id;
@override final  int workspaceId;
@override final  int amenityId;
@override final  String name;
@override@JsonKey() final  AmenityCategoryType category;
@override final  String? icon;
@override final  String? description;
@override final  double? addonPricePerHour;
@override@JsonKey() final  bool isComplimentary;

/// Create a copy of WorkspaceAmenityItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceAmenityItemCopyWith<_WorkspaceAmenityItem> get copyWith => __$WorkspaceAmenityItemCopyWithImpl<_WorkspaceAmenityItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceAmenityItem&&(identical(other.id, id) || other.id == id)&&(identical(other.workspaceId, workspaceId) || other.workspaceId == workspaceId)&&(identical(other.amenityId, amenityId) || other.amenityId == amenityId)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.description, description) || other.description == description)&&(identical(other.addonPricePerHour, addonPricePerHour) || other.addonPricePerHour == addonPricePerHour)&&(identical(other.isComplimentary, isComplimentary) || other.isComplimentary == isComplimentary));
}


@override
int get hashCode => Object.hash(runtimeType,id,workspaceId,amenityId,name,category,icon,description,addonPricePerHour,isComplimentary);

@override
String toString() {
  return 'WorkspaceAmenityItem(id: $id, workspaceId: $workspaceId, amenityId: $amenityId, name: $name, category: $category, icon: $icon, description: $description, addonPricePerHour: $addonPricePerHour, isComplimentary: $isComplimentary)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceAmenityItemCopyWith<$Res> implements $WorkspaceAmenityItemCopyWith<$Res> {
  factory _$WorkspaceAmenityItemCopyWith(_WorkspaceAmenityItem value, $Res Function(_WorkspaceAmenityItem) _then) = __$WorkspaceAmenityItemCopyWithImpl;
@override @useResult
$Res call({
 int id, int workspaceId, int amenityId, String name, AmenityCategoryType category, String? icon, String? description, double? addonPricePerHour, bool isComplimentary
});




}
/// @nodoc
class __$WorkspaceAmenityItemCopyWithImpl<$Res>
    implements _$WorkspaceAmenityItemCopyWith<$Res> {
  __$WorkspaceAmenityItemCopyWithImpl(this._self, this._then);

  final _WorkspaceAmenityItem _self;
  final $Res Function(_WorkspaceAmenityItem) _then;

/// Create a copy of WorkspaceAmenityItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? workspaceId = null,Object? amenityId = null,Object? name = null,Object? category = null,Object? icon = freezed,Object? description = freezed,Object? addonPricePerHour = freezed,Object? isComplimentary = null,}) {
  return _then(_WorkspaceAmenityItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,workspaceId: null == workspaceId ? _self.workspaceId : workspaceId // ignore: cast_nullable_to_non_nullable
as int,amenityId: null == amenityId ? _self.amenityId : amenityId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as AmenityCategoryType,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,addonPricePerHour: freezed == addonPricePerHour ? _self.addonPricePerHour : addonPricePerHour // ignore: cast_nullable_to_non_nullable
as double?,isComplimentary: null == isComplimentary ? _self.isComplimentary : isComplimentary // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$AmenityCatalogItem {

 int get id; String get name; AmenityCategoryType get category; String? get icon; String? get description;
/// Create a copy of AmenityCatalogItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AmenityCatalogItemCopyWith<AmenityCatalogItem> get copyWith => _$AmenityCatalogItemCopyWithImpl<AmenityCatalogItem>(this as AmenityCatalogItem, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AmenityCatalogItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,category,icon,description);

@override
String toString() {
  return 'AmenityCatalogItem(id: $id, name: $name, category: $category, icon: $icon, description: $description)';
}


}

/// @nodoc
abstract mixin class $AmenityCatalogItemCopyWith<$Res>  {
  factory $AmenityCatalogItemCopyWith(AmenityCatalogItem value, $Res Function(AmenityCatalogItem) _then) = _$AmenityCatalogItemCopyWithImpl;
@useResult
$Res call({
 int id, String name, AmenityCategoryType category, String? icon, String? description
});




}
/// @nodoc
class _$AmenityCatalogItemCopyWithImpl<$Res>
    implements $AmenityCatalogItemCopyWith<$Res> {
  _$AmenityCatalogItemCopyWithImpl(this._self, this._then);

  final AmenityCatalogItem _self;
  final $Res Function(AmenityCatalogItem) _then;

/// Create a copy of AmenityCatalogItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? category = null,Object? icon = freezed,Object? description = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as AmenityCategoryType,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AmenityCatalogItem].
extension AmenityCatalogItemPatterns on AmenityCatalogItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AmenityCatalogItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AmenityCatalogItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AmenityCatalogItem value)  $default,){
final _that = this;
switch (_that) {
case _AmenityCatalogItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AmenityCatalogItem value)?  $default,){
final _that = this;
switch (_that) {
case _AmenityCatalogItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  AmenityCategoryType category,  String? icon,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AmenityCatalogItem() when $default != null:
return $default(_that.id,_that.name,_that.category,_that.icon,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  AmenityCategoryType category,  String? icon,  String? description)  $default,) {final _that = this;
switch (_that) {
case _AmenityCatalogItem():
return $default(_that.id,_that.name,_that.category,_that.icon,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  AmenityCategoryType category,  String? icon,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _AmenityCatalogItem() when $default != null:
return $default(_that.id,_that.name,_that.category,_that.icon,_that.description);case _:
  return null;

}
}

}

/// @nodoc


class _AmenityCatalogItem implements AmenityCatalogItem {
  const _AmenityCatalogItem({required this.id, required this.name, this.category = AmenityCategoryType.comfort, this.icon, this.description});
  

@override final  int id;
@override final  String name;
@override@JsonKey() final  AmenityCategoryType category;
@override final  String? icon;
@override final  String? description;

/// Create a copy of AmenityCatalogItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AmenityCatalogItemCopyWith<_AmenityCatalogItem> get copyWith => __$AmenityCatalogItemCopyWithImpl<_AmenityCatalogItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AmenityCatalogItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,category,icon,description);

@override
String toString() {
  return 'AmenityCatalogItem(id: $id, name: $name, category: $category, icon: $icon, description: $description)';
}


}

/// @nodoc
abstract mixin class _$AmenityCatalogItemCopyWith<$Res> implements $AmenityCatalogItemCopyWith<$Res> {
  factory _$AmenityCatalogItemCopyWith(_AmenityCatalogItem value, $Res Function(_AmenityCatalogItem) _then) = __$AmenityCatalogItemCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, AmenityCategoryType category, String? icon, String? description
});




}
/// @nodoc
class __$AmenityCatalogItemCopyWithImpl<$Res>
    implements _$AmenityCatalogItemCopyWith<$Res> {
  __$AmenityCatalogItemCopyWithImpl(this._self, this._then);

  final _AmenityCatalogItem _self;
  final $Res Function(_AmenityCatalogItem) _then;

/// Create a copy of AmenityCatalogItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? category = null,Object? icon = freezed,Object? description = freezed,}) {
  return _then(_AmenityCatalogItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as AmenityCategoryType,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$WorkspaceResourcePreview {

 int get id; String get code; String get name; ResourceCategoryType get category; bool get selectable; int? get capacity; String? get typeName; double? get pricePerHour; String? get zoneName;
/// Create a copy of WorkspaceResourcePreview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceResourcePreviewCopyWith<WorkspaceResourcePreview> get copyWith => _$WorkspaceResourcePreviewCopyWithImpl<WorkspaceResourcePreview>(this as WorkspaceResourcePreview, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceResourcePreview&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.selectable, selectable) || other.selectable == selectable)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.typeName, typeName) || other.typeName == typeName)&&(identical(other.pricePerHour, pricePerHour) || other.pricePerHour == pricePerHour)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName));
}


@override
int get hashCode => Object.hash(runtimeType,id,code,name,category,selectable,capacity,typeName,pricePerHour,zoneName);

@override
String toString() {
  return 'WorkspaceResourcePreview(id: $id, code: $code, name: $name, category: $category, selectable: $selectable, capacity: $capacity, typeName: $typeName, pricePerHour: $pricePerHour, zoneName: $zoneName)';
}


}

/// @nodoc
abstract mixin class $WorkspaceResourcePreviewCopyWith<$Res>  {
  factory $WorkspaceResourcePreviewCopyWith(WorkspaceResourcePreview value, $Res Function(WorkspaceResourcePreview) _then) = _$WorkspaceResourcePreviewCopyWithImpl;
@useResult
$Res call({
 int id, String code, String name, ResourceCategoryType category, bool selectable, int? capacity, String? typeName, double? pricePerHour, String? zoneName
});




}
/// @nodoc
class _$WorkspaceResourcePreviewCopyWithImpl<$Res>
    implements $WorkspaceResourcePreviewCopyWith<$Res> {
  _$WorkspaceResourcePreviewCopyWithImpl(this._self, this._then);

  final WorkspaceResourcePreview _self;
  final $Res Function(WorkspaceResourcePreview) _then;

/// Create a copy of WorkspaceResourcePreview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? name = null,Object? category = null,Object? selectable = null,Object? capacity = freezed,Object? typeName = freezed,Object? pricePerHour = freezed,Object? zoneName = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as ResourceCategoryType,selectable: null == selectable ? _self.selectable : selectable // ignore: cast_nullable_to_non_nullable
as bool,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,typeName: freezed == typeName ? _self.typeName : typeName // ignore: cast_nullable_to_non_nullable
as String?,pricePerHour: freezed == pricePerHour ? _self.pricePerHour : pricePerHour // ignore: cast_nullable_to_non_nullable
as double?,zoneName: freezed == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkspaceResourcePreview].
extension WorkspaceResourcePreviewPatterns on WorkspaceResourcePreview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceResourcePreview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceResourcePreview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceResourcePreview value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceResourcePreview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceResourcePreview value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceResourcePreview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String code,  String name,  ResourceCategoryType category,  bool selectable,  int? capacity,  String? typeName,  double? pricePerHour,  String? zoneName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceResourcePreview() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.category,_that.selectable,_that.capacity,_that.typeName,_that.pricePerHour,_that.zoneName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String code,  String name,  ResourceCategoryType category,  bool selectable,  int? capacity,  String? typeName,  double? pricePerHour,  String? zoneName)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceResourcePreview():
return $default(_that.id,_that.code,_that.name,_that.category,_that.selectable,_that.capacity,_that.typeName,_that.pricePerHour,_that.zoneName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String code,  String name,  ResourceCategoryType category,  bool selectable,  int? capacity,  String? typeName,  double? pricePerHour,  String? zoneName)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceResourcePreview() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.category,_that.selectable,_that.capacity,_that.typeName,_that.pricePerHour,_that.zoneName);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceResourcePreview implements WorkspaceResourcePreview {
  const _WorkspaceResourcePreview({required this.id, required this.code, required this.name, required this.category, this.selectable = true, this.capacity, this.typeName, this.pricePerHour, this.zoneName});
  

@override final  int id;
@override final  String code;
@override final  String name;
@override final  ResourceCategoryType category;
@override@JsonKey() final  bool selectable;
@override final  int? capacity;
@override final  String? typeName;
@override final  double? pricePerHour;
@override final  String? zoneName;

/// Create a copy of WorkspaceResourcePreview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceResourcePreviewCopyWith<_WorkspaceResourcePreview> get copyWith => __$WorkspaceResourcePreviewCopyWithImpl<_WorkspaceResourcePreview>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceResourcePreview&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.selectable, selectable) || other.selectable == selectable)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.typeName, typeName) || other.typeName == typeName)&&(identical(other.pricePerHour, pricePerHour) || other.pricePerHour == pricePerHour)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName));
}


@override
int get hashCode => Object.hash(runtimeType,id,code,name,category,selectable,capacity,typeName,pricePerHour,zoneName);

@override
String toString() {
  return 'WorkspaceResourcePreview(id: $id, code: $code, name: $name, category: $category, selectable: $selectable, capacity: $capacity, typeName: $typeName, pricePerHour: $pricePerHour, zoneName: $zoneName)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceResourcePreviewCopyWith<$Res> implements $WorkspaceResourcePreviewCopyWith<$Res> {
  factory _$WorkspaceResourcePreviewCopyWith(_WorkspaceResourcePreview value, $Res Function(_WorkspaceResourcePreview) _then) = __$WorkspaceResourcePreviewCopyWithImpl;
@override @useResult
$Res call({
 int id, String code, String name, ResourceCategoryType category, bool selectable, int? capacity, String? typeName, double? pricePerHour, String? zoneName
});




}
/// @nodoc
class __$WorkspaceResourcePreviewCopyWithImpl<$Res>
    implements _$WorkspaceResourcePreviewCopyWith<$Res> {
  __$WorkspaceResourcePreviewCopyWithImpl(this._self, this._then);

  final _WorkspaceResourcePreview _self;
  final $Res Function(_WorkspaceResourcePreview) _then;

/// Create a copy of WorkspaceResourcePreview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? name = null,Object? category = null,Object? selectable = null,Object? capacity = freezed,Object? typeName = freezed,Object? pricePerHour = freezed,Object? zoneName = freezed,}) {
  return _then(_WorkspaceResourcePreview(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as ResourceCategoryType,selectable: null == selectable ? _self.selectable : selectable // ignore: cast_nullable_to_non_nullable
as bool,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,typeName: freezed == typeName ? _self.typeName : typeName // ignore: cast_nullable_to_non_nullable
as String?,pricePerHour: freezed == pricePerHour ? _self.pricePerHour : pricePerHour // ignore: cast_nullable_to_non_nullable
as double?,zoneName: freezed == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$WorkspaceFloorSummary {

 int get id; String get name; List<WorkspaceResourcePreview> get resources;
/// Create a copy of WorkspaceFloorSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceFloorSummaryCopyWith<WorkspaceFloorSummary> get copyWith => _$WorkspaceFloorSummaryCopyWithImpl<WorkspaceFloorSummary>(this as WorkspaceFloorSummary, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceFloorSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.resources, resources));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(resources));

@override
String toString() {
  return 'WorkspaceFloorSummary(id: $id, name: $name, resources: $resources)';
}


}

/// @nodoc
abstract mixin class $WorkspaceFloorSummaryCopyWith<$Res>  {
  factory $WorkspaceFloorSummaryCopyWith(WorkspaceFloorSummary value, $Res Function(WorkspaceFloorSummary) _then) = _$WorkspaceFloorSummaryCopyWithImpl;
@useResult
$Res call({
 int id, String name, List<WorkspaceResourcePreview> resources
});




}
/// @nodoc
class _$WorkspaceFloorSummaryCopyWithImpl<$Res>
    implements $WorkspaceFloorSummaryCopyWith<$Res> {
  _$WorkspaceFloorSummaryCopyWithImpl(this._self, this._then);

  final WorkspaceFloorSummary _self;
  final $Res Function(WorkspaceFloorSummary) _then;

/// Create a copy of WorkspaceFloorSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? resources = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,resources: null == resources ? _self.resources : resources // ignore: cast_nullable_to_non_nullable
as List<WorkspaceResourcePreview>,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkspaceFloorSummary].
extension WorkspaceFloorSummaryPatterns on WorkspaceFloorSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceFloorSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceFloorSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceFloorSummary value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceFloorSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceFloorSummary value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceFloorSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  List<WorkspaceResourcePreview> resources)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceFloorSummary() when $default != null:
return $default(_that.id,_that.name,_that.resources);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  List<WorkspaceResourcePreview> resources)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceFloorSummary():
return $default(_that.id,_that.name,_that.resources);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  List<WorkspaceResourcePreview> resources)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceFloorSummary() when $default != null:
return $default(_that.id,_that.name,_that.resources);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceFloorSummary implements WorkspaceFloorSummary {
  const _WorkspaceFloorSummary({required this.id, required this.name, final  List<WorkspaceResourcePreview> resources = const <WorkspaceResourcePreview>[]}): _resources = resources;
  

@override final  int id;
@override final  String name;
 final  List<WorkspaceResourcePreview> _resources;
@override@JsonKey() List<WorkspaceResourcePreview> get resources {
  if (_resources is EqualUnmodifiableListView) return _resources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_resources);
}


/// Create a copy of WorkspaceFloorSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceFloorSummaryCopyWith<_WorkspaceFloorSummary> get copyWith => __$WorkspaceFloorSummaryCopyWithImpl<_WorkspaceFloorSummary>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceFloorSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._resources, _resources));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_resources));

@override
String toString() {
  return 'WorkspaceFloorSummary(id: $id, name: $name, resources: $resources)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceFloorSummaryCopyWith<$Res> implements $WorkspaceFloorSummaryCopyWith<$Res> {
  factory _$WorkspaceFloorSummaryCopyWith(_WorkspaceFloorSummary value, $Res Function(_WorkspaceFloorSummary) _then) = __$WorkspaceFloorSummaryCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, List<WorkspaceResourcePreview> resources
});




}
/// @nodoc
class __$WorkspaceFloorSummaryCopyWithImpl<$Res>
    implements _$WorkspaceFloorSummaryCopyWith<$Res> {
  __$WorkspaceFloorSummaryCopyWithImpl(this._self, this._then);

  final _WorkspaceFloorSummary _self;
  final $Res Function(_WorkspaceFloorSummary) _then;

/// Create a copy of WorkspaceFloorSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? resources = null,}) {
  return _then(_WorkspaceFloorSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,resources: null == resources ? _self._resources : resources // ignore: cast_nullable_to_non_nullable
as List<WorkspaceResourcePreview>,
  ));
}


}

/// @nodoc
mixin _$WorkspaceDetail {

 int get id; String get name; WorkspaceCategory get category; String? get description; String? get address; String? get streetAddress; String? get district; String? get city; double? get latitude; double? get longitude; double? get areaSqm; double? get usableAreaSqm; String? get supportPhone; String? get supportEmail; String? get entryInstructions; BookingConfirmationMode get bookingConfirmationMode; List<String> get holidayCodes; List<WorkspaceHolidaySchedule> get holidaySchedules; List<WorkspaceHolidayPeriod> get holidayPeriods; WorkspaceHolidayClosure? get holidayClosure; int? get holidayCalendarThroughYear; int? get organizerId; String? get organizerName; int? get bookingCount; int? get totalBookings; List<WorkspaceOperatingHour> get operatingHours; List<CancellationRule> get cancellationRules;
/// Create a copy of WorkspaceDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceDetailCopyWith<WorkspaceDetail> get copyWith => _$WorkspaceDetailCopyWithImpl<WorkspaceDetail>(this as WorkspaceDetail, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.streetAddress, streetAddress) || other.streetAddress == streetAddress)&&(identical(other.district, district) || other.district == district)&&(identical(other.city, city) || other.city == city)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.areaSqm, areaSqm) || other.areaSqm == areaSqm)&&(identical(other.usableAreaSqm, usableAreaSqm) || other.usableAreaSqm == usableAreaSqm)&&(identical(other.supportPhone, supportPhone) || other.supportPhone == supportPhone)&&(identical(other.supportEmail, supportEmail) || other.supportEmail == supportEmail)&&(identical(other.entryInstructions, entryInstructions) || other.entryInstructions == entryInstructions)&&(identical(other.bookingConfirmationMode, bookingConfirmationMode) || other.bookingConfirmationMode == bookingConfirmationMode)&&const DeepCollectionEquality().equals(other.holidayCodes, holidayCodes)&&const DeepCollectionEquality().equals(other.holidaySchedules, holidaySchedules)&&const DeepCollectionEquality().equals(other.holidayPeriods, holidayPeriods)&&(identical(other.holidayClosure, holidayClosure) || other.holidayClosure == holidayClosure)&&(identical(other.holidayCalendarThroughYear, holidayCalendarThroughYear) || other.holidayCalendarThroughYear == holidayCalendarThroughYear)&&(identical(other.organizerId, organizerId) || other.organizerId == organizerId)&&(identical(other.organizerName, organizerName) || other.organizerName == organizerName)&&(identical(other.bookingCount, bookingCount) || other.bookingCount == bookingCount)&&(identical(other.totalBookings, totalBookings) || other.totalBookings == totalBookings)&&const DeepCollectionEquality().equals(other.operatingHours, operatingHours)&&const DeepCollectionEquality().equals(other.cancellationRules, cancellationRules));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,name,category,description,address,streetAddress,district,city,latitude,longitude,areaSqm,usableAreaSqm,supportPhone,supportEmail,entryInstructions,bookingConfirmationMode,const DeepCollectionEquality().hash(holidayCodes),const DeepCollectionEquality().hash(holidaySchedules),const DeepCollectionEquality().hash(holidayPeriods),holidayClosure,holidayCalendarThroughYear,organizerId,organizerName,bookingCount,totalBookings,const DeepCollectionEquality().hash(operatingHours),const DeepCollectionEquality().hash(cancellationRules)]);

@override
String toString() {
  return 'WorkspaceDetail(id: $id, name: $name, category: $category, description: $description, address: $address, streetAddress: $streetAddress, district: $district, city: $city, latitude: $latitude, longitude: $longitude, areaSqm: $areaSqm, usableAreaSqm: $usableAreaSqm, supportPhone: $supportPhone, supportEmail: $supportEmail, entryInstructions: $entryInstructions, bookingConfirmationMode: $bookingConfirmationMode, holidayCodes: $holidayCodes, holidaySchedules: $holidaySchedules, holidayPeriods: $holidayPeriods, holidayClosure: $holidayClosure, holidayCalendarThroughYear: $holidayCalendarThroughYear, organizerId: $organizerId, organizerName: $organizerName, bookingCount: $bookingCount, totalBookings: $totalBookings, operatingHours: $operatingHours, cancellationRules: $cancellationRules)';
}


}

/// @nodoc
abstract mixin class $WorkspaceDetailCopyWith<$Res>  {
  factory $WorkspaceDetailCopyWith(WorkspaceDetail value, $Res Function(WorkspaceDetail) _then) = _$WorkspaceDetailCopyWithImpl;
@useResult
$Res call({
 int id, String name, WorkspaceCategory category, String? description, String? address, String? streetAddress, String? district, String? city, double? latitude, double? longitude, double? areaSqm, double? usableAreaSqm, String? supportPhone, String? supportEmail, String? entryInstructions, BookingConfirmationMode bookingConfirmationMode, List<String> holidayCodes, List<WorkspaceHolidaySchedule> holidaySchedules, List<WorkspaceHolidayPeriod> holidayPeriods, WorkspaceHolidayClosure? holidayClosure, int? holidayCalendarThroughYear, int? organizerId, String? organizerName, int? bookingCount, int? totalBookings, List<WorkspaceOperatingHour> operatingHours, List<CancellationRule> cancellationRules
});


$WorkspaceHolidayClosureCopyWith<$Res>? get holidayClosure;

}
/// @nodoc
class _$WorkspaceDetailCopyWithImpl<$Res>
    implements $WorkspaceDetailCopyWith<$Res> {
  _$WorkspaceDetailCopyWithImpl(this._self, this._then);

  final WorkspaceDetail _self;
  final $Res Function(WorkspaceDetail) _then;

/// Create a copy of WorkspaceDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? category = null,Object? description = freezed,Object? address = freezed,Object? streetAddress = freezed,Object? district = freezed,Object? city = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? areaSqm = freezed,Object? usableAreaSqm = freezed,Object? supportPhone = freezed,Object? supportEmail = freezed,Object? entryInstructions = freezed,Object? bookingConfirmationMode = null,Object? holidayCodes = null,Object? holidaySchedules = null,Object? holidayPeriods = null,Object? holidayClosure = freezed,Object? holidayCalendarThroughYear = freezed,Object? organizerId = freezed,Object? organizerName = freezed,Object? bookingCount = freezed,Object? totalBookings = freezed,Object? operatingHours = null,Object? cancellationRules = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as WorkspaceCategory,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,streetAddress: freezed == streetAddress ? _self.streetAddress : streetAddress // ignore: cast_nullable_to_non_nullable
as String?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,areaSqm: freezed == areaSqm ? _self.areaSqm : areaSqm // ignore: cast_nullable_to_non_nullable
as double?,usableAreaSqm: freezed == usableAreaSqm ? _self.usableAreaSqm : usableAreaSqm // ignore: cast_nullable_to_non_nullable
as double?,supportPhone: freezed == supportPhone ? _self.supportPhone : supportPhone // ignore: cast_nullable_to_non_nullable
as String?,supportEmail: freezed == supportEmail ? _self.supportEmail : supportEmail // ignore: cast_nullable_to_non_nullable
as String?,entryInstructions: freezed == entryInstructions ? _self.entryInstructions : entryInstructions // ignore: cast_nullable_to_non_nullable
as String?,bookingConfirmationMode: null == bookingConfirmationMode ? _self.bookingConfirmationMode : bookingConfirmationMode // ignore: cast_nullable_to_non_nullable
as BookingConfirmationMode,holidayCodes: null == holidayCodes ? _self.holidayCodes : holidayCodes // ignore: cast_nullable_to_non_nullable
as List<String>,holidaySchedules: null == holidaySchedules ? _self.holidaySchedules : holidaySchedules // ignore: cast_nullable_to_non_nullable
as List<WorkspaceHolidaySchedule>,holidayPeriods: null == holidayPeriods ? _self.holidayPeriods : holidayPeriods // ignore: cast_nullable_to_non_nullable
as List<WorkspaceHolidayPeriod>,holidayClosure: freezed == holidayClosure ? _self.holidayClosure : holidayClosure // ignore: cast_nullable_to_non_nullable
as WorkspaceHolidayClosure?,holidayCalendarThroughYear: freezed == holidayCalendarThroughYear ? _self.holidayCalendarThroughYear : holidayCalendarThroughYear // ignore: cast_nullable_to_non_nullable
as int?,organizerId: freezed == organizerId ? _self.organizerId : organizerId // ignore: cast_nullable_to_non_nullable
as int?,organizerName: freezed == organizerName ? _self.organizerName : organizerName // ignore: cast_nullable_to_non_nullable
as String?,bookingCount: freezed == bookingCount ? _self.bookingCount : bookingCount // ignore: cast_nullable_to_non_nullable
as int?,totalBookings: freezed == totalBookings ? _self.totalBookings : totalBookings // ignore: cast_nullable_to_non_nullable
as int?,operatingHours: null == operatingHours ? _self.operatingHours : operatingHours // ignore: cast_nullable_to_non_nullable
as List<WorkspaceOperatingHour>,cancellationRules: null == cancellationRules ? _self.cancellationRules : cancellationRules // ignore: cast_nullable_to_non_nullable
as List<CancellationRule>,
  ));
}
/// Create a copy of WorkspaceDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkspaceHolidayClosureCopyWith<$Res>? get holidayClosure {
    if (_self.holidayClosure == null) {
    return null;
  }

  return $WorkspaceHolidayClosureCopyWith<$Res>(_self.holidayClosure!, (value) {
    return _then(_self.copyWith(holidayClosure: value));
  });
}
}


/// Adds pattern-matching-related methods to [WorkspaceDetail].
extension WorkspaceDetailPatterns on WorkspaceDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceDetail value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceDetail value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  WorkspaceCategory category,  String? description,  String? address,  String? streetAddress,  String? district,  String? city,  double? latitude,  double? longitude,  double? areaSqm,  double? usableAreaSqm,  String? supportPhone,  String? supportEmail,  String? entryInstructions,  BookingConfirmationMode bookingConfirmationMode,  List<String> holidayCodes,  List<WorkspaceHolidaySchedule> holidaySchedules,  List<WorkspaceHolidayPeriod> holidayPeriods,  WorkspaceHolidayClosure? holidayClosure,  int? holidayCalendarThroughYear,  int? organizerId,  String? organizerName,  int? bookingCount,  int? totalBookings,  List<WorkspaceOperatingHour> operatingHours,  List<CancellationRule> cancellationRules)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceDetail() when $default != null:
return $default(_that.id,_that.name,_that.category,_that.description,_that.address,_that.streetAddress,_that.district,_that.city,_that.latitude,_that.longitude,_that.areaSqm,_that.usableAreaSqm,_that.supportPhone,_that.supportEmail,_that.entryInstructions,_that.bookingConfirmationMode,_that.holidayCodes,_that.holidaySchedules,_that.holidayPeriods,_that.holidayClosure,_that.holidayCalendarThroughYear,_that.organizerId,_that.organizerName,_that.bookingCount,_that.totalBookings,_that.operatingHours,_that.cancellationRules);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  WorkspaceCategory category,  String? description,  String? address,  String? streetAddress,  String? district,  String? city,  double? latitude,  double? longitude,  double? areaSqm,  double? usableAreaSqm,  String? supportPhone,  String? supportEmail,  String? entryInstructions,  BookingConfirmationMode bookingConfirmationMode,  List<String> holidayCodes,  List<WorkspaceHolidaySchedule> holidaySchedules,  List<WorkspaceHolidayPeriod> holidayPeriods,  WorkspaceHolidayClosure? holidayClosure,  int? holidayCalendarThroughYear,  int? organizerId,  String? organizerName,  int? bookingCount,  int? totalBookings,  List<WorkspaceOperatingHour> operatingHours,  List<CancellationRule> cancellationRules)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceDetail():
return $default(_that.id,_that.name,_that.category,_that.description,_that.address,_that.streetAddress,_that.district,_that.city,_that.latitude,_that.longitude,_that.areaSqm,_that.usableAreaSqm,_that.supportPhone,_that.supportEmail,_that.entryInstructions,_that.bookingConfirmationMode,_that.holidayCodes,_that.holidaySchedules,_that.holidayPeriods,_that.holidayClosure,_that.holidayCalendarThroughYear,_that.organizerId,_that.organizerName,_that.bookingCount,_that.totalBookings,_that.operatingHours,_that.cancellationRules);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  WorkspaceCategory category,  String? description,  String? address,  String? streetAddress,  String? district,  String? city,  double? latitude,  double? longitude,  double? areaSqm,  double? usableAreaSqm,  String? supportPhone,  String? supportEmail,  String? entryInstructions,  BookingConfirmationMode bookingConfirmationMode,  List<String> holidayCodes,  List<WorkspaceHolidaySchedule> holidaySchedules,  List<WorkspaceHolidayPeriod> holidayPeriods,  WorkspaceHolidayClosure? holidayClosure,  int? holidayCalendarThroughYear,  int? organizerId,  String? organizerName,  int? bookingCount,  int? totalBookings,  List<WorkspaceOperatingHour> operatingHours,  List<CancellationRule> cancellationRules)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceDetail() when $default != null:
return $default(_that.id,_that.name,_that.category,_that.description,_that.address,_that.streetAddress,_that.district,_that.city,_that.latitude,_that.longitude,_that.areaSqm,_that.usableAreaSqm,_that.supportPhone,_that.supportEmail,_that.entryInstructions,_that.bookingConfirmationMode,_that.holidayCodes,_that.holidaySchedules,_that.holidayPeriods,_that.holidayClosure,_that.holidayCalendarThroughYear,_that.organizerId,_that.organizerName,_that.bookingCount,_that.totalBookings,_that.operatingHours,_that.cancellationRules);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceDetail implements WorkspaceDetail {
  const _WorkspaceDetail({required this.id, required this.name, this.category = WorkspaceCategory.other, this.description, this.address, this.streetAddress, this.district, this.city, this.latitude, this.longitude, this.areaSqm, this.usableAreaSqm, this.supportPhone, this.supportEmail, this.entryInstructions, this.bookingConfirmationMode = BookingConfirmationMode.instant, final  List<String> holidayCodes = const <String>[], final  List<WorkspaceHolidaySchedule> holidaySchedules = const <WorkspaceHolidaySchedule>[], final  List<WorkspaceHolidayPeriod> holidayPeriods = const <WorkspaceHolidayPeriod>[], this.holidayClosure, this.holidayCalendarThroughYear, this.organizerId, this.organizerName, this.bookingCount, this.totalBookings, final  List<WorkspaceOperatingHour> operatingHours = const <WorkspaceOperatingHour>[], final  List<CancellationRule> cancellationRules = const <CancellationRule>[]}): _holidayCodes = holidayCodes,_holidaySchedules = holidaySchedules,_holidayPeriods = holidayPeriods,_operatingHours = operatingHours,_cancellationRules = cancellationRules;
  

@override final  int id;
@override final  String name;
@override@JsonKey() final  WorkspaceCategory category;
@override final  String? description;
@override final  String? address;
@override final  String? streetAddress;
@override final  String? district;
@override final  String? city;
@override final  double? latitude;
@override final  double? longitude;
@override final  double? areaSqm;
@override final  double? usableAreaSqm;
@override final  String? supportPhone;
@override final  String? supportEmail;
@override final  String? entryInstructions;
@override@JsonKey() final  BookingConfirmationMode bookingConfirmationMode;
 final  List<String> _holidayCodes;
@override@JsonKey() List<String> get holidayCodes {
  if (_holidayCodes is EqualUnmodifiableListView) return _holidayCodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_holidayCodes);
}

 final  List<WorkspaceHolidaySchedule> _holidaySchedules;
@override@JsonKey() List<WorkspaceHolidaySchedule> get holidaySchedules {
  if (_holidaySchedules is EqualUnmodifiableListView) return _holidaySchedules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_holidaySchedules);
}

 final  List<WorkspaceHolidayPeriod> _holidayPeriods;
@override@JsonKey() List<WorkspaceHolidayPeriod> get holidayPeriods {
  if (_holidayPeriods is EqualUnmodifiableListView) return _holidayPeriods;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_holidayPeriods);
}

@override final  WorkspaceHolidayClosure? holidayClosure;
@override final  int? holidayCalendarThroughYear;
@override final  int? organizerId;
@override final  String? organizerName;
@override final  int? bookingCount;
@override final  int? totalBookings;
 final  List<WorkspaceOperatingHour> _operatingHours;
@override@JsonKey() List<WorkspaceOperatingHour> get operatingHours {
  if (_operatingHours is EqualUnmodifiableListView) return _operatingHours;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_operatingHours);
}

 final  List<CancellationRule> _cancellationRules;
@override@JsonKey() List<CancellationRule> get cancellationRules {
  if (_cancellationRules is EqualUnmodifiableListView) return _cancellationRules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cancellationRules);
}


/// Create a copy of WorkspaceDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceDetailCopyWith<_WorkspaceDetail> get copyWith => __$WorkspaceDetailCopyWithImpl<_WorkspaceDetail>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.streetAddress, streetAddress) || other.streetAddress == streetAddress)&&(identical(other.district, district) || other.district == district)&&(identical(other.city, city) || other.city == city)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.areaSqm, areaSqm) || other.areaSqm == areaSqm)&&(identical(other.usableAreaSqm, usableAreaSqm) || other.usableAreaSqm == usableAreaSqm)&&(identical(other.supportPhone, supportPhone) || other.supportPhone == supportPhone)&&(identical(other.supportEmail, supportEmail) || other.supportEmail == supportEmail)&&(identical(other.entryInstructions, entryInstructions) || other.entryInstructions == entryInstructions)&&(identical(other.bookingConfirmationMode, bookingConfirmationMode) || other.bookingConfirmationMode == bookingConfirmationMode)&&const DeepCollectionEquality().equals(other._holidayCodes, _holidayCodes)&&const DeepCollectionEquality().equals(other._holidaySchedules, _holidaySchedules)&&const DeepCollectionEquality().equals(other._holidayPeriods, _holidayPeriods)&&(identical(other.holidayClosure, holidayClosure) || other.holidayClosure == holidayClosure)&&(identical(other.holidayCalendarThroughYear, holidayCalendarThroughYear) || other.holidayCalendarThroughYear == holidayCalendarThroughYear)&&(identical(other.organizerId, organizerId) || other.organizerId == organizerId)&&(identical(other.organizerName, organizerName) || other.organizerName == organizerName)&&(identical(other.bookingCount, bookingCount) || other.bookingCount == bookingCount)&&(identical(other.totalBookings, totalBookings) || other.totalBookings == totalBookings)&&const DeepCollectionEquality().equals(other._operatingHours, _operatingHours)&&const DeepCollectionEquality().equals(other._cancellationRules, _cancellationRules));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,name,category,description,address,streetAddress,district,city,latitude,longitude,areaSqm,usableAreaSqm,supportPhone,supportEmail,entryInstructions,bookingConfirmationMode,const DeepCollectionEquality().hash(_holidayCodes),const DeepCollectionEquality().hash(_holidaySchedules),const DeepCollectionEquality().hash(_holidayPeriods),holidayClosure,holidayCalendarThroughYear,organizerId,organizerName,bookingCount,totalBookings,const DeepCollectionEquality().hash(_operatingHours),const DeepCollectionEquality().hash(_cancellationRules)]);

@override
String toString() {
  return 'WorkspaceDetail(id: $id, name: $name, category: $category, description: $description, address: $address, streetAddress: $streetAddress, district: $district, city: $city, latitude: $latitude, longitude: $longitude, areaSqm: $areaSqm, usableAreaSqm: $usableAreaSqm, supportPhone: $supportPhone, supportEmail: $supportEmail, entryInstructions: $entryInstructions, bookingConfirmationMode: $bookingConfirmationMode, holidayCodes: $holidayCodes, holidaySchedules: $holidaySchedules, holidayPeriods: $holidayPeriods, holidayClosure: $holidayClosure, holidayCalendarThroughYear: $holidayCalendarThroughYear, organizerId: $organizerId, organizerName: $organizerName, bookingCount: $bookingCount, totalBookings: $totalBookings, operatingHours: $operatingHours, cancellationRules: $cancellationRules)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceDetailCopyWith<$Res> implements $WorkspaceDetailCopyWith<$Res> {
  factory _$WorkspaceDetailCopyWith(_WorkspaceDetail value, $Res Function(_WorkspaceDetail) _then) = __$WorkspaceDetailCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, WorkspaceCategory category, String? description, String? address, String? streetAddress, String? district, String? city, double? latitude, double? longitude, double? areaSqm, double? usableAreaSqm, String? supportPhone, String? supportEmail, String? entryInstructions, BookingConfirmationMode bookingConfirmationMode, List<String> holidayCodes, List<WorkspaceHolidaySchedule> holidaySchedules, List<WorkspaceHolidayPeriod> holidayPeriods, WorkspaceHolidayClosure? holidayClosure, int? holidayCalendarThroughYear, int? organizerId, String? organizerName, int? bookingCount, int? totalBookings, List<WorkspaceOperatingHour> operatingHours, List<CancellationRule> cancellationRules
});


@override $WorkspaceHolidayClosureCopyWith<$Res>? get holidayClosure;

}
/// @nodoc
class __$WorkspaceDetailCopyWithImpl<$Res>
    implements _$WorkspaceDetailCopyWith<$Res> {
  __$WorkspaceDetailCopyWithImpl(this._self, this._then);

  final _WorkspaceDetail _self;
  final $Res Function(_WorkspaceDetail) _then;

/// Create a copy of WorkspaceDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? category = null,Object? description = freezed,Object? address = freezed,Object? streetAddress = freezed,Object? district = freezed,Object? city = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? areaSqm = freezed,Object? usableAreaSqm = freezed,Object? supportPhone = freezed,Object? supportEmail = freezed,Object? entryInstructions = freezed,Object? bookingConfirmationMode = null,Object? holidayCodes = null,Object? holidaySchedules = null,Object? holidayPeriods = null,Object? holidayClosure = freezed,Object? holidayCalendarThroughYear = freezed,Object? organizerId = freezed,Object? organizerName = freezed,Object? bookingCount = freezed,Object? totalBookings = freezed,Object? operatingHours = null,Object? cancellationRules = null,}) {
  return _then(_WorkspaceDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as WorkspaceCategory,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,streetAddress: freezed == streetAddress ? _self.streetAddress : streetAddress // ignore: cast_nullable_to_non_nullable
as String?,district: freezed == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,areaSqm: freezed == areaSqm ? _self.areaSqm : areaSqm // ignore: cast_nullable_to_non_nullable
as double?,usableAreaSqm: freezed == usableAreaSqm ? _self.usableAreaSqm : usableAreaSqm // ignore: cast_nullable_to_non_nullable
as double?,supportPhone: freezed == supportPhone ? _self.supportPhone : supportPhone // ignore: cast_nullable_to_non_nullable
as String?,supportEmail: freezed == supportEmail ? _self.supportEmail : supportEmail // ignore: cast_nullable_to_non_nullable
as String?,entryInstructions: freezed == entryInstructions ? _self.entryInstructions : entryInstructions // ignore: cast_nullable_to_non_nullable
as String?,bookingConfirmationMode: null == bookingConfirmationMode ? _self.bookingConfirmationMode : bookingConfirmationMode // ignore: cast_nullable_to_non_nullable
as BookingConfirmationMode,holidayCodes: null == holidayCodes ? _self._holidayCodes : holidayCodes // ignore: cast_nullable_to_non_nullable
as List<String>,holidaySchedules: null == holidaySchedules ? _self._holidaySchedules : holidaySchedules // ignore: cast_nullable_to_non_nullable
as List<WorkspaceHolidaySchedule>,holidayPeriods: null == holidayPeriods ? _self._holidayPeriods : holidayPeriods // ignore: cast_nullable_to_non_nullable
as List<WorkspaceHolidayPeriod>,holidayClosure: freezed == holidayClosure ? _self.holidayClosure : holidayClosure // ignore: cast_nullable_to_non_nullable
as WorkspaceHolidayClosure?,holidayCalendarThroughYear: freezed == holidayCalendarThroughYear ? _self.holidayCalendarThroughYear : holidayCalendarThroughYear // ignore: cast_nullable_to_non_nullable
as int?,organizerId: freezed == organizerId ? _self.organizerId : organizerId // ignore: cast_nullable_to_non_nullable
as int?,organizerName: freezed == organizerName ? _self.organizerName : organizerName // ignore: cast_nullable_to_non_nullable
as String?,bookingCount: freezed == bookingCount ? _self.bookingCount : bookingCount // ignore: cast_nullable_to_non_nullable
as int?,totalBookings: freezed == totalBookings ? _self.totalBookings : totalBookings // ignore: cast_nullable_to_non_nullable
as int?,operatingHours: null == operatingHours ? _self._operatingHours : operatingHours // ignore: cast_nullable_to_non_nullable
as List<WorkspaceOperatingHour>,cancellationRules: null == cancellationRules ? _self._cancellationRules : cancellationRules // ignore: cast_nullable_to_non_nullable
as List<CancellationRule>,
  ));
}

/// Create a copy of WorkspaceDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkspaceHolidayClosureCopyWith<$Res>? get holidayClosure {
    if (_self.holidayClosure == null) {
    return null;
  }

  return $WorkspaceHolidayClosureCopyWith<$Res>(_self.holidayClosure!, (value) {
    return _then(_self.copyWith(holidayClosure: value));
  });
}
}

// dart format on
