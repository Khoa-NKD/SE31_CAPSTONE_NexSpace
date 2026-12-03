// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workspace_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WorkspaceHolidayPeriod {

 String get code; String get name; String get start; String get end;
/// Create a copy of WorkspaceHolidayPeriod
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceHolidayPeriodCopyWith<WorkspaceHolidayPeriod> get copyWith => _$WorkspaceHolidayPeriodCopyWithImpl<WorkspaceHolidayPeriod>(this as WorkspaceHolidayPeriod, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceHolidayPeriod&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end));
}


@override
int get hashCode => Object.hash(runtimeType,code,name,start,end);

@override
String toString() {
  return 'WorkspaceHolidayPeriod(code: $code, name: $name, start: $start, end: $end)';
}


}

/// @nodoc
abstract mixin class $WorkspaceHolidayPeriodCopyWith<$Res>  {
  factory $WorkspaceHolidayPeriodCopyWith(WorkspaceHolidayPeriod value, $Res Function(WorkspaceHolidayPeriod) _then) = _$WorkspaceHolidayPeriodCopyWithImpl;
@useResult
$Res call({
 String code, String name, String start, String end
});




}
/// @nodoc
class _$WorkspaceHolidayPeriodCopyWithImpl<$Res>
    implements $WorkspaceHolidayPeriodCopyWith<$Res> {
  _$WorkspaceHolidayPeriodCopyWithImpl(this._self, this._then);

  final WorkspaceHolidayPeriod _self;
  final $Res Function(WorkspaceHolidayPeriod) _then;

/// Create a copy of WorkspaceHolidayPeriod
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? name = null,Object? start = null,Object? end = null,}) {
  return _then(_self.copyWith(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as String,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkspaceHolidayPeriod].
extension WorkspaceHolidayPeriodPatterns on WorkspaceHolidayPeriod {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceHolidayPeriod value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceHolidayPeriod() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceHolidayPeriod value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceHolidayPeriod():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceHolidayPeriod value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceHolidayPeriod() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String name,  String start,  String end)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceHolidayPeriod() when $default != null:
return $default(_that.code,_that.name,_that.start,_that.end);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String name,  String start,  String end)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceHolidayPeriod():
return $default(_that.code,_that.name,_that.start,_that.end);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String name,  String start,  String end)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceHolidayPeriod() when $default != null:
return $default(_that.code,_that.name,_that.start,_that.end);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceHolidayPeriod implements WorkspaceHolidayPeriod {
  const _WorkspaceHolidayPeriod({required this.code, required this.name, required this.start, required this.end});
  

@override final  String code;
@override final  String name;
@override final  String start;
@override final  String end;

/// Create a copy of WorkspaceHolidayPeriod
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceHolidayPeriodCopyWith<_WorkspaceHolidayPeriod> get copyWith => __$WorkspaceHolidayPeriodCopyWithImpl<_WorkspaceHolidayPeriod>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceHolidayPeriod&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end));
}


@override
int get hashCode => Object.hash(runtimeType,code,name,start,end);

@override
String toString() {
  return 'WorkspaceHolidayPeriod(code: $code, name: $name, start: $start, end: $end)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceHolidayPeriodCopyWith<$Res> implements $WorkspaceHolidayPeriodCopyWith<$Res> {
  factory _$WorkspaceHolidayPeriodCopyWith(_WorkspaceHolidayPeriod value, $Res Function(_WorkspaceHolidayPeriod) _then) = __$WorkspaceHolidayPeriodCopyWithImpl;
@override @useResult
$Res call({
 String code, String name, String start, String end
});




}
/// @nodoc
class __$WorkspaceHolidayPeriodCopyWithImpl<$Res>
    implements _$WorkspaceHolidayPeriodCopyWith<$Res> {
  __$WorkspaceHolidayPeriodCopyWithImpl(this._self, this._then);

  final _WorkspaceHolidayPeriod _self;
  final $Res Function(_WorkspaceHolidayPeriod) _then;

/// Create a copy of WorkspaceHolidayPeriod
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? name = null,Object? start = null,Object? end = null,}) {
  return _then(_WorkspaceHolidayPeriod(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as String,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$WorkspaceHolidaySchedule {

 String get code; String get startDate; String get endDate;
/// Create a copy of WorkspaceHolidaySchedule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceHolidayScheduleCopyWith<WorkspaceHolidaySchedule> get copyWith => _$WorkspaceHolidayScheduleCopyWithImpl<WorkspaceHolidaySchedule>(this as WorkspaceHolidaySchedule, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceHolidaySchedule&&(identical(other.code, code) || other.code == code)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate));
}


@override
int get hashCode => Object.hash(runtimeType,code,startDate,endDate);

@override
String toString() {
  return 'WorkspaceHolidaySchedule(code: $code, startDate: $startDate, endDate: $endDate)';
}


}

/// @nodoc
abstract mixin class $WorkspaceHolidayScheduleCopyWith<$Res>  {
  factory $WorkspaceHolidayScheduleCopyWith(WorkspaceHolidaySchedule value, $Res Function(WorkspaceHolidaySchedule) _then) = _$WorkspaceHolidayScheduleCopyWithImpl;
@useResult
$Res call({
 String code, String startDate, String endDate
});




}
/// @nodoc
class _$WorkspaceHolidayScheduleCopyWithImpl<$Res>
    implements $WorkspaceHolidayScheduleCopyWith<$Res> {
  _$WorkspaceHolidayScheduleCopyWithImpl(this._self, this._then);

  final WorkspaceHolidaySchedule _self;
  final $Res Function(WorkspaceHolidaySchedule) _then;

/// Create a copy of WorkspaceHolidaySchedule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? startDate = null,Object? endDate = null,}) {
  return _then(_self.copyWith(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkspaceHolidaySchedule].
extension WorkspaceHolidaySchedulePatterns on WorkspaceHolidaySchedule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceHolidaySchedule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceHolidaySchedule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceHolidaySchedule value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceHolidaySchedule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceHolidaySchedule value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceHolidaySchedule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String startDate,  String endDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceHolidaySchedule() when $default != null:
return $default(_that.code,_that.startDate,_that.endDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String startDate,  String endDate)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceHolidaySchedule():
return $default(_that.code,_that.startDate,_that.endDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String startDate,  String endDate)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceHolidaySchedule() when $default != null:
return $default(_that.code,_that.startDate,_that.endDate);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceHolidaySchedule implements WorkspaceHolidaySchedule {
  const _WorkspaceHolidaySchedule({required this.code, required this.startDate, required this.endDate});
  

@override final  String code;
@override final  String startDate;
@override final  String endDate;

/// Create a copy of WorkspaceHolidaySchedule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceHolidayScheduleCopyWith<_WorkspaceHolidaySchedule> get copyWith => __$WorkspaceHolidayScheduleCopyWithImpl<_WorkspaceHolidaySchedule>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceHolidaySchedule&&(identical(other.code, code) || other.code == code)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate));
}


@override
int get hashCode => Object.hash(runtimeType,code,startDate,endDate);

@override
String toString() {
  return 'WorkspaceHolidaySchedule(code: $code, startDate: $startDate, endDate: $endDate)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceHolidayScheduleCopyWith<$Res> implements $WorkspaceHolidayScheduleCopyWith<$Res> {
  factory _$WorkspaceHolidayScheduleCopyWith(_WorkspaceHolidaySchedule value, $Res Function(_WorkspaceHolidaySchedule) _then) = __$WorkspaceHolidayScheduleCopyWithImpl;
@override @useResult
$Res call({
 String code, String startDate, String endDate
});




}
/// @nodoc
class __$WorkspaceHolidayScheduleCopyWithImpl<$Res>
    implements _$WorkspaceHolidayScheduleCopyWith<$Res> {
  __$WorkspaceHolidayScheduleCopyWithImpl(this._self, this._then);

  final _WorkspaceHolidaySchedule _self;
  final $Res Function(_WorkspaceHolidaySchedule) _then;

/// Create a copy of WorkspaceHolidaySchedule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? startDate = null,Object? endDate = null,}) {
  return _then(_WorkspaceHolidaySchedule(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$WorkspaceHolidayClosure {

 List<String> get names; String get start; String get end; String? get reopensAt;
/// Create a copy of WorkspaceHolidayClosure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceHolidayClosureCopyWith<WorkspaceHolidayClosure> get copyWith => _$WorkspaceHolidayClosureCopyWithImpl<WorkspaceHolidayClosure>(this as WorkspaceHolidayClosure, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceHolidayClosure&&const DeepCollectionEquality().equals(other.names, names)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.reopensAt, reopensAt) || other.reopensAt == reopensAt));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(names),start,end,reopensAt);

@override
String toString() {
  return 'WorkspaceHolidayClosure(names: $names, start: $start, end: $end, reopensAt: $reopensAt)';
}


}

/// @nodoc
abstract mixin class $WorkspaceHolidayClosureCopyWith<$Res>  {
  factory $WorkspaceHolidayClosureCopyWith(WorkspaceHolidayClosure value, $Res Function(WorkspaceHolidayClosure) _then) = _$WorkspaceHolidayClosureCopyWithImpl;
@useResult
$Res call({
 List<String> names, String start, String end, String? reopensAt
});




}
/// @nodoc
class _$WorkspaceHolidayClosureCopyWithImpl<$Res>
    implements $WorkspaceHolidayClosureCopyWith<$Res> {
  _$WorkspaceHolidayClosureCopyWithImpl(this._self, this._then);

  final WorkspaceHolidayClosure _self;
  final $Res Function(WorkspaceHolidayClosure) _then;

/// Create a copy of WorkspaceHolidayClosure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? names = null,Object? start = null,Object? end = null,Object? reopensAt = freezed,}) {
  return _then(_self.copyWith(
names: null == names ? _self.names : names // ignore: cast_nullable_to_non_nullable
as List<String>,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as String,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as String,reopensAt: freezed == reopensAt ? _self.reopensAt : reopensAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkspaceHolidayClosure].
extension WorkspaceHolidayClosurePatterns on WorkspaceHolidayClosure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceHolidayClosure value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceHolidayClosure() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceHolidayClosure value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceHolidayClosure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceHolidayClosure value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceHolidayClosure() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> names,  String start,  String end,  String? reopensAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceHolidayClosure() when $default != null:
return $default(_that.names,_that.start,_that.end,_that.reopensAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> names,  String start,  String end,  String? reopensAt)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceHolidayClosure():
return $default(_that.names,_that.start,_that.end,_that.reopensAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> names,  String start,  String end,  String? reopensAt)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceHolidayClosure() when $default != null:
return $default(_that.names,_that.start,_that.end,_that.reopensAt);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceHolidayClosure implements WorkspaceHolidayClosure {
  const _WorkspaceHolidayClosure({final  List<String> names = const <String>[], required this.start, required this.end, this.reopensAt}): _names = names;
  

 final  List<String> _names;
@override@JsonKey() List<String> get names {
  if (_names is EqualUnmodifiableListView) return _names;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_names);
}

@override final  String start;
@override final  String end;
@override final  String? reopensAt;

/// Create a copy of WorkspaceHolidayClosure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceHolidayClosureCopyWith<_WorkspaceHolidayClosure> get copyWith => __$WorkspaceHolidayClosureCopyWithImpl<_WorkspaceHolidayClosure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceHolidayClosure&&const DeepCollectionEquality().equals(other._names, _names)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.reopensAt, reopensAt) || other.reopensAt == reopensAt));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_names),start,end,reopensAt);

@override
String toString() {
  return 'WorkspaceHolidayClosure(names: $names, start: $start, end: $end, reopensAt: $reopensAt)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceHolidayClosureCopyWith<$Res> implements $WorkspaceHolidayClosureCopyWith<$Res> {
  factory _$WorkspaceHolidayClosureCopyWith(_WorkspaceHolidayClosure value, $Res Function(_WorkspaceHolidayClosure) _then) = __$WorkspaceHolidayClosureCopyWithImpl;
@override @useResult
$Res call({
 List<String> names, String start, String end, String? reopensAt
});




}
/// @nodoc
class __$WorkspaceHolidayClosureCopyWithImpl<$Res>
    implements _$WorkspaceHolidayClosureCopyWith<$Res> {
  __$WorkspaceHolidayClosureCopyWithImpl(this._self, this._then);

  final _WorkspaceHolidayClosure _self;
  final $Res Function(_WorkspaceHolidayClosure) _then;

/// Create a copy of WorkspaceHolidayClosure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? names = null,Object? start = null,Object? end = null,Object? reopensAt = freezed,}) {
  return _then(_WorkspaceHolidayClosure(
names: null == names ? _self._names : names // ignore: cast_nullable_to_non_nullable
as List<String>,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as String,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as String,reopensAt: freezed == reopensAt ? _self.reopensAt : reopensAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$WorkspaceSummary {

 int get id; String get name; WorkspaceCategory get category; String? get description; String? get address; String? get streetAddress; String? get district; String? get city; double? get latitude; double? get longitude; double? get distanceKm; double? get areaSqm; double? get usableAreaSqm; String? get supportPhone; BookingConfirmationMode get bookingConfirmationMode; List<String> get holidayCodes; List<WorkspaceHolidaySchedule> get holidaySchedules; List<WorkspaceHolidayPeriod> get holidayPeriods; WorkspaceHolidayClosure? get holidayClosure; int? get holidayCalendarThroughYear; int? get featuredOrder; int? get organizerId; String? get organizerName; int? get bookingCount; int? get totalBookings; double? get pricePerHour; double? get rating; int? get reviewsCount; String? get coverImageUrl;
/// Create a copy of WorkspaceSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceSummaryCopyWith<WorkspaceSummary> get copyWith => _$WorkspaceSummaryCopyWithImpl<WorkspaceSummary>(this as WorkspaceSummary, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.streetAddress, streetAddress) || other.streetAddress == streetAddress)&&(identical(other.district, district) || other.district == district)&&(identical(other.city, city) || other.city == city)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.areaSqm, areaSqm) || other.areaSqm == areaSqm)&&(identical(other.usableAreaSqm, usableAreaSqm) || other.usableAreaSqm == usableAreaSqm)&&(identical(other.supportPhone, supportPhone) || other.supportPhone == supportPhone)&&(identical(other.bookingConfirmationMode, bookingConfirmationMode) || other.bookingConfirmationMode == bookingConfirmationMode)&&const DeepCollectionEquality().equals(other.holidayCodes, holidayCodes)&&const DeepCollectionEquality().equals(other.holidaySchedules, holidaySchedules)&&const DeepCollectionEquality().equals(other.holidayPeriods, holidayPeriods)&&(identical(other.holidayClosure, holidayClosure) || other.holidayClosure == holidayClosure)&&(identical(other.holidayCalendarThroughYear, holidayCalendarThroughYear) || other.holidayCalendarThroughYear == holidayCalendarThroughYear)&&(identical(other.featuredOrder, featuredOrder) || other.featuredOrder == featuredOrder)&&(identical(other.organizerId, organizerId) || other.organizerId == organizerId)&&(identical(other.organizerName, organizerName) || other.organizerName == organizerName)&&(identical(other.bookingCount, bookingCount) || other.bookingCount == bookingCount)&&(identical(other.totalBookings, totalBookings) || other.totalBookings == totalBookings)&&(identical(other.pricePerHour, pricePerHour) || other.pricePerHour == pricePerHour)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.reviewsCount, reviewsCount) || other.reviewsCount == reviewsCount)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,name,category,description,address,streetAddress,district,city,latitude,longitude,distanceKm,areaSqm,usableAreaSqm,supportPhone,bookingConfirmationMode,const DeepCollectionEquality().hash(holidayCodes),const DeepCollectionEquality().hash(holidaySchedules),const DeepCollectionEquality().hash(holidayPeriods),holidayClosure,holidayCalendarThroughYear,featuredOrder,organizerId,organizerName,bookingCount,totalBookings,pricePerHour,rating,reviewsCount,coverImageUrl]);

@override
String toString() {
  return 'WorkspaceSummary(id: $id, name: $name, category: $category, description: $description, address: $address, streetAddress: $streetAddress, district: $district, city: $city, latitude: $latitude, longitude: $longitude, distanceKm: $distanceKm, areaSqm: $areaSqm, usableAreaSqm: $usableAreaSqm, supportPhone: $supportPhone, bookingConfirmationMode: $bookingConfirmationMode, holidayCodes: $holidayCodes, holidaySchedules: $holidaySchedules, holidayPeriods: $holidayPeriods, holidayClosure: $holidayClosure, holidayCalendarThroughYear: $holidayCalendarThroughYear, featuredOrder: $featuredOrder, organizerId: $organizerId, organizerName: $organizerName, bookingCount: $bookingCount, totalBookings: $totalBookings, pricePerHour: $pricePerHour, rating: $rating, reviewsCount: $reviewsCount, coverImageUrl: $coverImageUrl)';
}


}

/// @nodoc
abstract mixin class $WorkspaceSummaryCopyWith<$Res>  {
  factory $WorkspaceSummaryCopyWith(WorkspaceSummary value, $Res Function(WorkspaceSummary) _then) = _$WorkspaceSummaryCopyWithImpl;
@useResult
$Res call({
 int id, String name, WorkspaceCategory category, String? description, String? address, String? streetAddress, String? district, String? city, double? latitude, double? longitude, double? distanceKm, double? areaSqm, double? usableAreaSqm, String? supportPhone, BookingConfirmationMode bookingConfirmationMode, List<String> holidayCodes, List<WorkspaceHolidaySchedule> holidaySchedules, List<WorkspaceHolidayPeriod> holidayPeriods, WorkspaceHolidayClosure? holidayClosure, int? holidayCalendarThroughYear, int? featuredOrder, int? organizerId, String? organizerName, int? bookingCount, int? totalBookings, double? pricePerHour, double? rating, int? reviewsCount, String? coverImageUrl
});


$WorkspaceHolidayClosureCopyWith<$Res>? get holidayClosure;

}
/// @nodoc
class _$WorkspaceSummaryCopyWithImpl<$Res>
    implements $WorkspaceSummaryCopyWith<$Res> {
  _$WorkspaceSummaryCopyWithImpl(this._self, this._then);

  final WorkspaceSummary _self;
  final $Res Function(WorkspaceSummary) _then;

/// Create a copy of WorkspaceSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? category = null,Object? description = freezed,Object? address = freezed,Object? streetAddress = freezed,Object? district = freezed,Object? city = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? distanceKm = freezed,Object? areaSqm = freezed,Object? usableAreaSqm = freezed,Object? supportPhone = freezed,Object? bookingConfirmationMode = null,Object? holidayCodes = null,Object? holidaySchedules = null,Object? holidayPeriods = null,Object? holidayClosure = freezed,Object? holidayCalendarThroughYear = freezed,Object? featuredOrder = freezed,Object? organizerId = freezed,Object? organizerName = freezed,Object? bookingCount = freezed,Object? totalBookings = freezed,Object? pricePerHour = freezed,Object? rating = freezed,Object? reviewsCount = freezed,Object? coverImageUrl = freezed,}) {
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
as double?,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double?,areaSqm: freezed == areaSqm ? _self.areaSqm : areaSqm // ignore: cast_nullable_to_non_nullable
as double?,usableAreaSqm: freezed == usableAreaSqm ? _self.usableAreaSqm : usableAreaSqm // ignore: cast_nullable_to_non_nullable
as double?,supportPhone: freezed == supportPhone ? _self.supportPhone : supportPhone // ignore: cast_nullable_to_non_nullable
as String?,bookingConfirmationMode: null == bookingConfirmationMode ? _self.bookingConfirmationMode : bookingConfirmationMode // ignore: cast_nullable_to_non_nullable
as BookingConfirmationMode,holidayCodes: null == holidayCodes ? _self.holidayCodes : holidayCodes // ignore: cast_nullable_to_non_nullable
as List<String>,holidaySchedules: null == holidaySchedules ? _self.holidaySchedules : holidaySchedules // ignore: cast_nullable_to_non_nullable
as List<WorkspaceHolidaySchedule>,holidayPeriods: null == holidayPeriods ? _self.holidayPeriods : holidayPeriods // ignore: cast_nullable_to_non_nullable
as List<WorkspaceHolidayPeriod>,holidayClosure: freezed == holidayClosure ? _self.holidayClosure : holidayClosure // ignore: cast_nullable_to_non_nullable
as WorkspaceHolidayClosure?,holidayCalendarThroughYear: freezed == holidayCalendarThroughYear ? _self.holidayCalendarThroughYear : holidayCalendarThroughYear // ignore: cast_nullable_to_non_nullable
as int?,featuredOrder: freezed == featuredOrder ? _self.featuredOrder : featuredOrder // ignore: cast_nullable_to_non_nullable
as int?,organizerId: freezed == organizerId ? _self.organizerId : organizerId // ignore: cast_nullable_to_non_nullable
as int?,organizerName: freezed == organizerName ? _self.organizerName : organizerName // ignore: cast_nullable_to_non_nullable
as String?,bookingCount: freezed == bookingCount ? _self.bookingCount : bookingCount // ignore: cast_nullable_to_non_nullable
as int?,totalBookings: freezed == totalBookings ? _self.totalBookings : totalBookings // ignore: cast_nullable_to_non_nullable
as int?,pricePerHour: freezed == pricePerHour ? _self.pricePerHour : pricePerHour // ignore: cast_nullable_to_non_nullable
as double?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double?,reviewsCount: freezed == reviewsCount ? _self.reviewsCount : reviewsCount // ignore: cast_nullable_to_non_nullable
as int?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of WorkspaceSummary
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


/// Adds pattern-matching-related methods to [WorkspaceSummary].
extension WorkspaceSummaryPatterns on WorkspaceSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceSummary value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceSummary value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  WorkspaceCategory category,  String? description,  String? address,  String? streetAddress,  String? district,  String? city,  double? latitude,  double? longitude,  double? distanceKm,  double? areaSqm,  double? usableAreaSqm,  String? supportPhone,  BookingConfirmationMode bookingConfirmationMode,  List<String> holidayCodes,  List<WorkspaceHolidaySchedule> holidaySchedules,  List<WorkspaceHolidayPeriod> holidayPeriods,  WorkspaceHolidayClosure? holidayClosure,  int? holidayCalendarThroughYear,  int? featuredOrder,  int? organizerId,  String? organizerName,  int? bookingCount,  int? totalBookings,  double? pricePerHour,  double? rating,  int? reviewsCount,  String? coverImageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceSummary() when $default != null:
return $default(_that.id,_that.name,_that.category,_that.description,_that.address,_that.streetAddress,_that.district,_that.city,_that.latitude,_that.longitude,_that.distanceKm,_that.areaSqm,_that.usableAreaSqm,_that.supportPhone,_that.bookingConfirmationMode,_that.holidayCodes,_that.holidaySchedules,_that.holidayPeriods,_that.holidayClosure,_that.holidayCalendarThroughYear,_that.featuredOrder,_that.organizerId,_that.organizerName,_that.bookingCount,_that.totalBookings,_that.pricePerHour,_that.rating,_that.reviewsCount,_that.coverImageUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  WorkspaceCategory category,  String? description,  String? address,  String? streetAddress,  String? district,  String? city,  double? latitude,  double? longitude,  double? distanceKm,  double? areaSqm,  double? usableAreaSqm,  String? supportPhone,  BookingConfirmationMode bookingConfirmationMode,  List<String> holidayCodes,  List<WorkspaceHolidaySchedule> holidaySchedules,  List<WorkspaceHolidayPeriod> holidayPeriods,  WorkspaceHolidayClosure? holidayClosure,  int? holidayCalendarThroughYear,  int? featuredOrder,  int? organizerId,  String? organizerName,  int? bookingCount,  int? totalBookings,  double? pricePerHour,  double? rating,  int? reviewsCount,  String? coverImageUrl)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceSummary():
return $default(_that.id,_that.name,_that.category,_that.description,_that.address,_that.streetAddress,_that.district,_that.city,_that.latitude,_that.longitude,_that.distanceKm,_that.areaSqm,_that.usableAreaSqm,_that.supportPhone,_that.bookingConfirmationMode,_that.holidayCodes,_that.holidaySchedules,_that.holidayPeriods,_that.holidayClosure,_that.holidayCalendarThroughYear,_that.featuredOrder,_that.organizerId,_that.organizerName,_that.bookingCount,_that.totalBookings,_that.pricePerHour,_that.rating,_that.reviewsCount,_that.coverImageUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  WorkspaceCategory category,  String? description,  String? address,  String? streetAddress,  String? district,  String? city,  double? latitude,  double? longitude,  double? distanceKm,  double? areaSqm,  double? usableAreaSqm,  String? supportPhone,  BookingConfirmationMode bookingConfirmationMode,  List<String> holidayCodes,  List<WorkspaceHolidaySchedule> holidaySchedules,  List<WorkspaceHolidayPeriod> holidayPeriods,  WorkspaceHolidayClosure? holidayClosure,  int? holidayCalendarThroughYear,  int? featuredOrder,  int? organizerId,  String? organizerName,  int? bookingCount,  int? totalBookings,  double? pricePerHour,  double? rating,  int? reviewsCount,  String? coverImageUrl)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceSummary() when $default != null:
return $default(_that.id,_that.name,_that.category,_that.description,_that.address,_that.streetAddress,_that.district,_that.city,_that.latitude,_that.longitude,_that.distanceKm,_that.areaSqm,_that.usableAreaSqm,_that.supportPhone,_that.bookingConfirmationMode,_that.holidayCodes,_that.holidaySchedules,_that.holidayPeriods,_that.holidayClosure,_that.holidayCalendarThroughYear,_that.featuredOrder,_that.organizerId,_that.organizerName,_that.bookingCount,_that.totalBookings,_that.pricePerHour,_that.rating,_that.reviewsCount,_that.coverImageUrl);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceSummary implements WorkspaceSummary {
  const _WorkspaceSummary({required this.id, required this.name, this.category = WorkspaceCategory.other, this.description, this.address, this.streetAddress, this.district, this.city, this.latitude, this.longitude, this.distanceKm, this.areaSqm, this.usableAreaSqm, this.supportPhone, this.bookingConfirmationMode = BookingConfirmationMode.instant, final  List<String> holidayCodes = const <String>[], final  List<WorkspaceHolidaySchedule> holidaySchedules = const <WorkspaceHolidaySchedule>[], final  List<WorkspaceHolidayPeriod> holidayPeriods = const <WorkspaceHolidayPeriod>[], this.holidayClosure, this.holidayCalendarThroughYear, this.featuredOrder, this.organizerId, this.organizerName, this.bookingCount, this.totalBookings, this.pricePerHour, this.rating, this.reviewsCount, this.coverImageUrl}): _holidayCodes = holidayCodes,_holidaySchedules = holidaySchedules,_holidayPeriods = holidayPeriods;
  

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
@override final  double? distanceKm;
@override final  double? areaSqm;
@override final  double? usableAreaSqm;
@override final  String? supportPhone;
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
@override final  int? featuredOrder;
@override final  int? organizerId;
@override final  String? organizerName;
@override final  int? bookingCount;
@override final  int? totalBookings;
@override final  double? pricePerHour;
@override final  double? rating;
@override final  int? reviewsCount;
@override final  String? coverImageUrl;

/// Create a copy of WorkspaceSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceSummaryCopyWith<_WorkspaceSummary> get copyWith => __$WorkspaceSummaryCopyWithImpl<_WorkspaceSummary>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.streetAddress, streetAddress) || other.streetAddress == streetAddress)&&(identical(other.district, district) || other.district == district)&&(identical(other.city, city) || other.city == city)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.areaSqm, areaSqm) || other.areaSqm == areaSqm)&&(identical(other.usableAreaSqm, usableAreaSqm) || other.usableAreaSqm == usableAreaSqm)&&(identical(other.supportPhone, supportPhone) || other.supportPhone == supportPhone)&&(identical(other.bookingConfirmationMode, bookingConfirmationMode) || other.bookingConfirmationMode == bookingConfirmationMode)&&const DeepCollectionEquality().equals(other._holidayCodes, _holidayCodes)&&const DeepCollectionEquality().equals(other._holidaySchedules, _holidaySchedules)&&const DeepCollectionEquality().equals(other._holidayPeriods, _holidayPeriods)&&(identical(other.holidayClosure, holidayClosure) || other.holidayClosure == holidayClosure)&&(identical(other.holidayCalendarThroughYear, holidayCalendarThroughYear) || other.holidayCalendarThroughYear == holidayCalendarThroughYear)&&(identical(other.featuredOrder, featuredOrder) || other.featuredOrder == featuredOrder)&&(identical(other.organizerId, organizerId) || other.organizerId == organizerId)&&(identical(other.organizerName, organizerName) || other.organizerName == organizerName)&&(identical(other.bookingCount, bookingCount) || other.bookingCount == bookingCount)&&(identical(other.totalBookings, totalBookings) || other.totalBookings == totalBookings)&&(identical(other.pricePerHour, pricePerHour) || other.pricePerHour == pricePerHour)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.reviewsCount, reviewsCount) || other.reviewsCount == reviewsCount)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,name,category,description,address,streetAddress,district,city,latitude,longitude,distanceKm,areaSqm,usableAreaSqm,supportPhone,bookingConfirmationMode,const DeepCollectionEquality().hash(_holidayCodes),const DeepCollectionEquality().hash(_holidaySchedules),const DeepCollectionEquality().hash(_holidayPeriods),holidayClosure,holidayCalendarThroughYear,featuredOrder,organizerId,organizerName,bookingCount,totalBookings,pricePerHour,rating,reviewsCount,coverImageUrl]);

@override
String toString() {
  return 'WorkspaceSummary(id: $id, name: $name, category: $category, description: $description, address: $address, streetAddress: $streetAddress, district: $district, city: $city, latitude: $latitude, longitude: $longitude, distanceKm: $distanceKm, areaSqm: $areaSqm, usableAreaSqm: $usableAreaSqm, supportPhone: $supportPhone, bookingConfirmationMode: $bookingConfirmationMode, holidayCodes: $holidayCodes, holidaySchedules: $holidaySchedules, holidayPeriods: $holidayPeriods, holidayClosure: $holidayClosure, holidayCalendarThroughYear: $holidayCalendarThroughYear, featuredOrder: $featuredOrder, organizerId: $organizerId, organizerName: $organizerName, bookingCount: $bookingCount, totalBookings: $totalBookings, pricePerHour: $pricePerHour, rating: $rating, reviewsCount: $reviewsCount, coverImageUrl: $coverImageUrl)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceSummaryCopyWith<$Res> implements $WorkspaceSummaryCopyWith<$Res> {
  factory _$WorkspaceSummaryCopyWith(_WorkspaceSummary value, $Res Function(_WorkspaceSummary) _then) = __$WorkspaceSummaryCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, WorkspaceCategory category, String? description, String? address, String? streetAddress, String? district, String? city, double? latitude, double? longitude, double? distanceKm, double? areaSqm, double? usableAreaSqm, String? supportPhone, BookingConfirmationMode bookingConfirmationMode, List<String> holidayCodes, List<WorkspaceHolidaySchedule> holidaySchedules, List<WorkspaceHolidayPeriod> holidayPeriods, WorkspaceHolidayClosure? holidayClosure, int? holidayCalendarThroughYear, int? featuredOrder, int? organizerId, String? organizerName, int? bookingCount, int? totalBookings, double? pricePerHour, double? rating, int? reviewsCount, String? coverImageUrl
});


@override $WorkspaceHolidayClosureCopyWith<$Res>? get holidayClosure;

}
/// @nodoc
class __$WorkspaceSummaryCopyWithImpl<$Res>
    implements _$WorkspaceSummaryCopyWith<$Res> {
  __$WorkspaceSummaryCopyWithImpl(this._self, this._then);

  final _WorkspaceSummary _self;
  final $Res Function(_WorkspaceSummary) _then;

/// Create a copy of WorkspaceSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? category = null,Object? description = freezed,Object? address = freezed,Object? streetAddress = freezed,Object? district = freezed,Object? city = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? distanceKm = freezed,Object? areaSqm = freezed,Object? usableAreaSqm = freezed,Object? supportPhone = freezed,Object? bookingConfirmationMode = null,Object? holidayCodes = null,Object? holidaySchedules = null,Object? holidayPeriods = null,Object? holidayClosure = freezed,Object? holidayCalendarThroughYear = freezed,Object? featuredOrder = freezed,Object? organizerId = freezed,Object? organizerName = freezed,Object? bookingCount = freezed,Object? totalBookings = freezed,Object? pricePerHour = freezed,Object? rating = freezed,Object? reviewsCount = freezed,Object? coverImageUrl = freezed,}) {
  return _then(_WorkspaceSummary(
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
as double?,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double?,areaSqm: freezed == areaSqm ? _self.areaSqm : areaSqm // ignore: cast_nullable_to_non_nullable
as double?,usableAreaSqm: freezed == usableAreaSqm ? _self.usableAreaSqm : usableAreaSqm // ignore: cast_nullable_to_non_nullable
as double?,supportPhone: freezed == supportPhone ? _self.supportPhone : supportPhone // ignore: cast_nullable_to_non_nullable
as String?,bookingConfirmationMode: null == bookingConfirmationMode ? _self.bookingConfirmationMode : bookingConfirmationMode // ignore: cast_nullable_to_non_nullable
as BookingConfirmationMode,holidayCodes: null == holidayCodes ? _self._holidayCodes : holidayCodes // ignore: cast_nullable_to_non_nullable
as List<String>,holidaySchedules: null == holidaySchedules ? _self._holidaySchedules : holidaySchedules // ignore: cast_nullable_to_non_nullable
as List<WorkspaceHolidaySchedule>,holidayPeriods: null == holidayPeriods ? _self._holidayPeriods : holidayPeriods // ignore: cast_nullable_to_non_nullable
as List<WorkspaceHolidayPeriod>,holidayClosure: freezed == holidayClosure ? _self.holidayClosure : holidayClosure // ignore: cast_nullable_to_non_nullable
as WorkspaceHolidayClosure?,holidayCalendarThroughYear: freezed == holidayCalendarThroughYear ? _self.holidayCalendarThroughYear : holidayCalendarThroughYear // ignore: cast_nullable_to_non_nullable
as int?,featuredOrder: freezed == featuredOrder ? _self.featuredOrder : featuredOrder // ignore: cast_nullable_to_non_nullable
as int?,organizerId: freezed == organizerId ? _self.organizerId : organizerId // ignore: cast_nullable_to_non_nullable
as int?,organizerName: freezed == organizerName ? _self.organizerName : organizerName // ignore: cast_nullable_to_non_nullable
as String?,bookingCount: freezed == bookingCount ? _self.bookingCount : bookingCount // ignore: cast_nullable_to_non_nullable
as int?,totalBookings: freezed == totalBookings ? _self.totalBookings : totalBookings // ignore: cast_nullable_to_non_nullable
as int?,pricePerHour: freezed == pricePerHour ? _self.pricePerHour : pricePerHour // ignore: cast_nullable_to_non_nullable
as double?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double?,reviewsCount: freezed == reviewsCount ? _self.reviewsCount : reviewsCount // ignore: cast_nullable_to_non_nullable
as int?,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of WorkspaceSummary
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
