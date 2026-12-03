// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'floor_map.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FloorDecorationItem {

 String get id; String get kind; String get label; double get posX; double get posY; double get width; double get height; double get rotation; String get color; String? get icon;
/// Create a copy of FloorDecorationItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FloorDecorationItemCopyWith<FloorDecorationItem> get copyWith => _$FloorDecorationItemCopyWithImpl<FloorDecorationItem>(this as FloorDecorationItem, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FloorDecorationItem&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.label, label) || other.label == label)&&(identical(other.posX, posX) || other.posX == posX)&&(identical(other.posY, posY) || other.posY == posY)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.rotation, rotation) || other.rotation == rotation)&&(identical(other.color, color) || other.color == color)&&(identical(other.icon, icon) || other.icon == icon));
}


@override
int get hashCode => Object.hash(runtimeType,id,kind,label,posX,posY,width,height,rotation,color,icon);

@override
String toString() {
  return 'FloorDecorationItem(id: $id, kind: $kind, label: $label, posX: $posX, posY: $posY, width: $width, height: $height, rotation: $rotation, color: $color, icon: $icon)';
}


}

/// @nodoc
abstract mixin class $FloorDecorationItemCopyWith<$Res>  {
  factory $FloorDecorationItemCopyWith(FloorDecorationItem value, $Res Function(FloorDecorationItem) _then) = _$FloorDecorationItemCopyWithImpl;
@useResult
$Res call({
 String id, String kind, String label, double posX, double posY, double width, double height, double rotation, String color, String? icon
});




}
/// @nodoc
class _$FloorDecorationItemCopyWithImpl<$Res>
    implements $FloorDecorationItemCopyWith<$Res> {
  _$FloorDecorationItemCopyWithImpl(this._self, this._then);

  final FloorDecorationItem _self;
  final $Res Function(FloorDecorationItem) _then;

/// Create a copy of FloorDecorationItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? label = null,Object? posX = null,Object? posY = null,Object? width = null,Object? height = null,Object? rotation = null,Object? color = null,Object? icon = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,posX: null == posX ? _self.posX : posX // ignore: cast_nullable_to_non_nullable
as double,posY: null == posY ? _self.posY : posY // ignore: cast_nullable_to_non_nullable
as double,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as double,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double,rotation: null == rotation ? _self.rotation : rotation // ignore: cast_nullable_to_non_nullable
as double,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FloorDecorationItem].
extension FloorDecorationItemPatterns on FloorDecorationItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FloorDecorationItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FloorDecorationItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FloorDecorationItem value)  $default,){
final _that = this;
switch (_that) {
case _FloorDecorationItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FloorDecorationItem value)?  $default,){
final _that = this;
switch (_that) {
case _FloorDecorationItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String kind,  String label,  double posX,  double posY,  double width,  double height,  double rotation,  String color,  String? icon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FloorDecorationItem() when $default != null:
return $default(_that.id,_that.kind,_that.label,_that.posX,_that.posY,_that.width,_that.height,_that.rotation,_that.color,_that.icon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String kind,  String label,  double posX,  double posY,  double width,  double height,  double rotation,  String color,  String? icon)  $default,) {final _that = this;
switch (_that) {
case _FloorDecorationItem():
return $default(_that.id,_that.kind,_that.label,_that.posX,_that.posY,_that.width,_that.height,_that.rotation,_that.color,_that.icon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String kind,  String label,  double posX,  double posY,  double width,  double height,  double rotation,  String color,  String? icon)?  $default,) {final _that = this;
switch (_that) {
case _FloorDecorationItem() when $default != null:
return $default(_that.id,_that.kind,_that.label,_that.posX,_that.posY,_that.width,_that.height,_that.rotation,_that.color,_that.icon);case _:
  return null;

}
}

}

/// @nodoc


class _FloorDecorationItem implements FloorDecorationItem {
  const _FloorDecorationItem({required this.id, this.kind = 'OTHER', required this.label, required this.posX, required this.posY, required this.width, required this.height, this.rotation = 0, this.color = '#CBD5E1', this.icon});
  

@override final  String id;
@override@JsonKey() final  String kind;
@override final  String label;
@override final  double posX;
@override final  double posY;
@override final  double width;
@override final  double height;
@override@JsonKey() final  double rotation;
@override@JsonKey() final  String color;
@override final  String? icon;

/// Create a copy of FloorDecorationItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FloorDecorationItemCopyWith<_FloorDecorationItem> get copyWith => __$FloorDecorationItemCopyWithImpl<_FloorDecorationItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FloorDecorationItem&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.label, label) || other.label == label)&&(identical(other.posX, posX) || other.posX == posX)&&(identical(other.posY, posY) || other.posY == posY)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.rotation, rotation) || other.rotation == rotation)&&(identical(other.color, color) || other.color == color)&&(identical(other.icon, icon) || other.icon == icon));
}


@override
int get hashCode => Object.hash(runtimeType,id,kind,label,posX,posY,width,height,rotation,color,icon);

@override
String toString() {
  return 'FloorDecorationItem(id: $id, kind: $kind, label: $label, posX: $posX, posY: $posY, width: $width, height: $height, rotation: $rotation, color: $color, icon: $icon)';
}


}

/// @nodoc
abstract mixin class _$FloorDecorationItemCopyWith<$Res> implements $FloorDecorationItemCopyWith<$Res> {
  factory _$FloorDecorationItemCopyWith(_FloorDecorationItem value, $Res Function(_FloorDecorationItem) _then) = __$FloorDecorationItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String kind, String label, double posX, double posY, double width, double height, double rotation, String color, String? icon
});




}
/// @nodoc
class __$FloorDecorationItemCopyWithImpl<$Res>
    implements _$FloorDecorationItemCopyWith<$Res> {
  __$FloorDecorationItemCopyWithImpl(this._self, this._then);

  final _FloorDecorationItem _self;
  final $Res Function(_FloorDecorationItem) _then;

/// Create a copy of FloorDecorationItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? label = null,Object? posX = null,Object? posY = null,Object? width = null,Object? height = null,Object? rotation = null,Object? color = null,Object? icon = freezed,}) {
  return _then(_FloorDecorationItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,posX: null == posX ? _self.posX : posX // ignore: cast_nullable_to_non_nullable
as double,posY: null == posY ? _self.posY : posY // ignore: cast_nullable_to_non_nullable
as double,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as double,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double,rotation: null == rotation ? _self.rotation : rotation // ignore: cast_nullable_to_non_nullable
as double,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$FloorResourceNode {

 int get id; String get code; String get name; SeatCategory get category; double get posX; double get posY; double get width; double get height; double get rotation; bool get selectable; int? get capacity; String? get typeName; double? get pricePerHour; String? get zoneName; AvailabilityStatus get state;
/// Create a copy of FloorResourceNode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FloorResourceNodeCopyWith<FloorResourceNode> get copyWith => _$FloorResourceNodeCopyWithImpl<FloorResourceNode>(this as FloorResourceNode, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FloorResourceNode&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.posX, posX) || other.posX == posX)&&(identical(other.posY, posY) || other.posY == posY)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.rotation, rotation) || other.rotation == rotation)&&(identical(other.selectable, selectable) || other.selectable == selectable)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.typeName, typeName) || other.typeName == typeName)&&(identical(other.pricePerHour, pricePerHour) || other.pricePerHour == pricePerHour)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName)&&(identical(other.state, state) || other.state == state));
}


@override
int get hashCode => Object.hash(runtimeType,id,code,name,category,posX,posY,width,height,rotation,selectable,capacity,typeName,pricePerHour,zoneName,state);

@override
String toString() {
  return 'FloorResourceNode(id: $id, code: $code, name: $name, category: $category, posX: $posX, posY: $posY, width: $width, height: $height, rotation: $rotation, selectable: $selectable, capacity: $capacity, typeName: $typeName, pricePerHour: $pricePerHour, zoneName: $zoneName, state: $state)';
}


}

/// @nodoc
abstract mixin class $FloorResourceNodeCopyWith<$Res>  {
  factory $FloorResourceNodeCopyWith(FloorResourceNode value, $Res Function(FloorResourceNode) _then) = _$FloorResourceNodeCopyWithImpl;
@useResult
$Res call({
 int id, String code, String name, SeatCategory category, double posX, double posY, double width, double height, double rotation, bool selectable, int? capacity, String? typeName, double? pricePerHour, String? zoneName, AvailabilityStatus state
});




}
/// @nodoc
class _$FloorResourceNodeCopyWithImpl<$Res>
    implements $FloorResourceNodeCopyWith<$Res> {
  _$FloorResourceNodeCopyWithImpl(this._self, this._then);

  final FloorResourceNode _self;
  final $Res Function(FloorResourceNode) _then;

/// Create a copy of FloorResourceNode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? name = null,Object? category = null,Object? posX = null,Object? posY = null,Object? width = null,Object? height = null,Object? rotation = null,Object? selectable = null,Object? capacity = freezed,Object? typeName = freezed,Object? pricePerHour = freezed,Object? zoneName = freezed,Object? state = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as SeatCategory,posX: null == posX ? _self.posX : posX // ignore: cast_nullable_to_non_nullable
as double,posY: null == posY ? _self.posY : posY // ignore: cast_nullable_to_non_nullable
as double,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as double,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double,rotation: null == rotation ? _self.rotation : rotation // ignore: cast_nullable_to_non_nullable
as double,selectable: null == selectable ? _self.selectable : selectable // ignore: cast_nullable_to_non_nullable
as bool,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,typeName: freezed == typeName ? _self.typeName : typeName // ignore: cast_nullable_to_non_nullable
as String?,pricePerHour: freezed == pricePerHour ? _self.pricePerHour : pricePerHour // ignore: cast_nullable_to_non_nullable
as double?,zoneName: freezed == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as AvailabilityStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [FloorResourceNode].
extension FloorResourceNodePatterns on FloorResourceNode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FloorResourceNode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FloorResourceNode() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FloorResourceNode value)  $default,){
final _that = this;
switch (_that) {
case _FloorResourceNode():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FloorResourceNode value)?  $default,){
final _that = this;
switch (_that) {
case _FloorResourceNode() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String code,  String name,  SeatCategory category,  double posX,  double posY,  double width,  double height,  double rotation,  bool selectable,  int? capacity,  String? typeName,  double? pricePerHour,  String? zoneName,  AvailabilityStatus state)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FloorResourceNode() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.category,_that.posX,_that.posY,_that.width,_that.height,_that.rotation,_that.selectable,_that.capacity,_that.typeName,_that.pricePerHour,_that.zoneName,_that.state);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String code,  String name,  SeatCategory category,  double posX,  double posY,  double width,  double height,  double rotation,  bool selectable,  int? capacity,  String? typeName,  double? pricePerHour,  String? zoneName,  AvailabilityStatus state)  $default,) {final _that = this;
switch (_that) {
case _FloorResourceNode():
return $default(_that.id,_that.code,_that.name,_that.category,_that.posX,_that.posY,_that.width,_that.height,_that.rotation,_that.selectable,_that.capacity,_that.typeName,_that.pricePerHour,_that.zoneName,_that.state);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String code,  String name,  SeatCategory category,  double posX,  double posY,  double width,  double height,  double rotation,  bool selectable,  int? capacity,  String? typeName,  double? pricePerHour,  String? zoneName,  AvailabilityStatus state)?  $default,) {final _that = this;
switch (_that) {
case _FloorResourceNode() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.category,_that.posX,_that.posY,_that.width,_that.height,_that.rotation,_that.selectable,_that.capacity,_that.typeName,_that.pricePerHour,_that.zoneName,_that.state);case _:
  return null;

}
}

}

/// @nodoc


class _FloorResourceNode implements FloorResourceNode {
  const _FloorResourceNode({required this.id, required this.code, required this.name, required this.category, this.posX = 0, this.posY = 0, this.width = 60, this.height = 60, this.rotation = 0, this.selectable = true, this.capacity, this.typeName, this.pricePerHour, this.zoneName, this.state = AvailabilityStatus.available});
  

@override final  int id;
@override final  String code;
@override final  String name;
@override final  SeatCategory category;
@override@JsonKey() final  double posX;
@override@JsonKey() final  double posY;
@override@JsonKey() final  double width;
@override@JsonKey() final  double height;
@override@JsonKey() final  double rotation;
@override@JsonKey() final  bool selectable;
@override final  int? capacity;
@override final  String? typeName;
@override final  double? pricePerHour;
@override final  String? zoneName;
@override@JsonKey() final  AvailabilityStatus state;

/// Create a copy of FloorResourceNode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FloorResourceNodeCopyWith<_FloorResourceNode> get copyWith => __$FloorResourceNodeCopyWithImpl<_FloorResourceNode>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FloorResourceNode&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.posX, posX) || other.posX == posX)&&(identical(other.posY, posY) || other.posY == posY)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.rotation, rotation) || other.rotation == rotation)&&(identical(other.selectable, selectable) || other.selectable == selectable)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.typeName, typeName) || other.typeName == typeName)&&(identical(other.pricePerHour, pricePerHour) || other.pricePerHour == pricePerHour)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName)&&(identical(other.state, state) || other.state == state));
}


@override
int get hashCode => Object.hash(runtimeType,id,code,name,category,posX,posY,width,height,rotation,selectable,capacity,typeName,pricePerHour,zoneName,state);

@override
String toString() {
  return 'FloorResourceNode(id: $id, code: $code, name: $name, category: $category, posX: $posX, posY: $posY, width: $width, height: $height, rotation: $rotation, selectable: $selectable, capacity: $capacity, typeName: $typeName, pricePerHour: $pricePerHour, zoneName: $zoneName, state: $state)';
}


}

/// @nodoc
abstract mixin class _$FloorResourceNodeCopyWith<$Res> implements $FloorResourceNodeCopyWith<$Res> {
  factory _$FloorResourceNodeCopyWith(_FloorResourceNode value, $Res Function(_FloorResourceNode) _then) = __$FloorResourceNodeCopyWithImpl;
@override @useResult
$Res call({
 int id, String code, String name, SeatCategory category, double posX, double posY, double width, double height, double rotation, bool selectable, int? capacity, String? typeName, double? pricePerHour, String? zoneName, AvailabilityStatus state
});




}
/// @nodoc
class __$FloorResourceNodeCopyWithImpl<$Res>
    implements _$FloorResourceNodeCopyWith<$Res> {
  __$FloorResourceNodeCopyWithImpl(this._self, this._then);

  final _FloorResourceNode _self;
  final $Res Function(_FloorResourceNode) _then;

/// Create a copy of FloorResourceNode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? name = null,Object? category = null,Object? posX = null,Object? posY = null,Object? width = null,Object? height = null,Object? rotation = null,Object? selectable = null,Object? capacity = freezed,Object? typeName = freezed,Object? pricePerHour = freezed,Object? zoneName = freezed,Object? state = null,}) {
  return _then(_FloorResourceNode(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as SeatCategory,posX: null == posX ? _self.posX : posX // ignore: cast_nullable_to_non_nullable
as double,posY: null == posY ? _self.posY : posY // ignore: cast_nullable_to_non_nullable
as double,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as double,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double,rotation: null == rotation ? _self.rotation : rotation // ignore: cast_nullable_to_non_nullable
as double,selectable: null == selectable ? _self.selectable : selectable // ignore: cast_nullable_to_non_nullable
as bool,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,typeName: freezed == typeName ? _self.typeName : typeName // ignore: cast_nullable_to_non_nullable
as String?,pricePerHour: freezed == pricePerHour ? _self.pricePerHour : pricePerHour // ignore: cast_nullable_to_non_nullable
as double?,zoneName: freezed == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as AvailabilityStatus,
  ));
}


}

/// @nodoc
mixin _$FloorPlanLayout {

 int get id; String get name; double get width; double get height; double? get pixelsPerMetre; List<FloorResourceNode> get resources; List<FloorDecorationItem> get decorations;
/// Create a copy of FloorPlanLayout
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FloorPlanLayoutCopyWith<FloorPlanLayout> get copyWith => _$FloorPlanLayoutCopyWithImpl<FloorPlanLayout>(this as FloorPlanLayout, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FloorPlanLayout&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.pixelsPerMetre, pixelsPerMetre) || other.pixelsPerMetre == pixelsPerMetre)&&const DeepCollectionEquality().equals(other.resources, resources)&&const DeepCollectionEquality().equals(other.decorations, decorations));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,width,height,pixelsPerMetre,const DeepCollectionEquality().hash(resources),const DeepCollectionEquality().hash(decorations));

@override
String toString() {
  return 'FloorPlanLayout(id: $id, name: $name, width: $width, height: $height, pixelsPerMetre: $pixelsPerMetre, resources: $resources, decorations: $decorations)';
}


}

/// @nodoc
abstract mixin class $FloorPlanLayoutCopyWith<$Res>  {
  factory $FloorPlanLayoutCopyWith(FloorPlanLayout value, $Res Function(FloorPlanLayout) _then) = _$FloorPlanLayoutCopyWithImpl;
@useResult
$Res call({
 int id, String name, double width, double height, double? pixelsPerMetre, List<FloorResourceNode> resources, List<FloorDecorationItem> decorations
});




}
/// @nodoc
class _$FloorPlanLayoutCopyWithImpl<$Res>
    implements $FloorPlanLayoutCopyWith<$Res> {
  _$FloorPlanLayoutCopyWithImpl(this._self, this._then);

  final FloorPlanLayout _self;
  final $Res Function(FloorPlanLayout) _then;

/// Create a copy of FloorPlanLayout
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? width = null,Object? height = null,Object? pixelsPerMetre = freezed,Object? resources = null,Object? decorations = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as double,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double,pixelsPerMetre: freezed == pixelsPerMetre ? _self.pixelsPerMetre : pixelsPerMetre // ignore: cast_nullable_to_non_nullable
as double?,resources: null == resources ? _self.resources : resources // ignore: cast_nullable_to_non_nullable
as List<FloorResourceNode>,decorations: null == decorations ? _self.decorations : decorations // ignore: cast_nullable_to_non_nullable
as List<FloorDecorationItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [FloorPlanLayout].
extension FloorPlanLayoutPatterns on FloorPlanLayout {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FloorPlanLayout value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FloorPlanLayout() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FloorPlanLayout value)  $default,){
final _that = this;
switch (_that) {
case _FloorPlanLayout():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FloorPlanLayout value)?  $default,){
final _that = this;
switch (_that) {
case _FloorPlanLayout() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  double width,  double height,  double? pixelsPerMetre,  List<FloorResourceNode> resources,  List<FloorDecorationItem> decorations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FloorPlanLayout() when $default != null:
return $default(_that.id,_that.name,_that.width,_that.height,_that.pixelsPerMetre,_that.resources,_that.decorations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  double width,  double height,  double? pixelsPerMetre,  List<FloorResourceNode> resources,  List<FloorDecorationItem> decorations)  $default,) {final _that = this;
switch (_that) {
case _FloorPlanLayout():
return $default(_that.id,_that.name,_that.width,_that.height,_that.pixelsPerMetre,_that.resources,_that.decorations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  double width,  double height,  double? pixelsPerMetre,  List<FloorResourceNode> resources,  List<FloorDecorationItem> decorations)?  $default,) {final _that = this;
switch (_that) {
case _FloorPlanLayout() when $default != null:
return $default(_that.id,_that.name,_that.width,_that.height,_that.pixelsPerMetre,_that.resources,_that.decorations);case _:
  return null;

}
}

}

/// @nodoc


class _FloorPlanLayout implements FloorPlanLayout {
  const _FloorPlanLayout({required this.id, required this.name, this.width = 800, this.height = 600, this.pixelsPerMetre, final  List<FloorResourceNode> resources = const <FloorResourceNode>[], final  List<FloorDecorationItem> decorations = const <FloorDecorationItem>[]}): _resources = resources,_decorations = decorations;
  

@override final  int id;
@override final  String name;
@override@JsonKey() final  double width;
@override@JsonKey() final  double height;
@override final  double? pixelsPerMetre;
 final  List<FloorResourceNode> _resources;
@override@JsonKey() List<FloorResourceNode> get resources {
  if (_resources is EqualUnmodifiableListView) return _resources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_resources);
}

 final  List<FloorDecorationItem> _decorations;
@override@JsonKey() List<FloorDecorationItem> get decorations {
  if (_decorations is EqualUnmodifiableListView) return _decorations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_decorations);
}


/// Create a copy of FloorPlanLayout
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FloorPlanLayoutCopyWith<_FloorPlanLayout> get copyWith => __$FloorPlanLayoutCopyWithImpl<_FloorPlanLayout>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FloorPlanLayout&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.pixelsPerMetre, pixelsPerMetre) || other.pixelsPerMetre == pixelsPerMetre)&&const DeepCollectionEquality().equals(other._resources, _resources)&&const DeepCollectionEquality().equals(other._decorations, _decorations));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,width,height,pixelsPerMetre,const DeepCollectionEquality().hash(_resources),const DeepCollectionEquality().hash(_decorations));

@override
String toString() {
  return 'FloorPlanLayout(id: $id, name: $name, width: $width, height: $height, pixelsPerMetre: $pixelsPerMetre, resources: $resources, decorations: $decorations)';
}


}

/// @nodoc
abstract mixin class _$FloorPlanLayoutCopyWith<$Res> implements $FloorPlanLayoutCopyWith<$Res> {
  factory _$FloorPlanLayoutCopyWith(_FloorPlanLayout value, $Res Function(_FloorPlanLayout) _then) = __$FloorPlanLayoutCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, double width, double height, double? pixelsPerMetre, List<FloorResourceNode> resources, List<FloorDecorationItem> decorations
});




}
/// @nodoc
class __$FloorPlanLayoutCopyWithImpl<$Res>
    implements _$FloorPlanLayoutCopyWith<$Res> {
  __$FloorPlanLayoutCopyWithImpl(this._self, this._then);

  final _FloorPlanLayout _self;
  final $Res Function(_FloorPlanLayout) _then;

/// Create a copy of FloorPlanLayout
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? width = null,Object? height = null,Object? pixelsPerMetre = freezed,Object? resources = null,Object? decorations = null,}) {
  return _then(_FloorPlanLayout(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as double,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double,pixelsPerMetre: freezed == pixelsPerMetre ? _self.pixelsPerMetre : pixelsPerMetre // ignore: cast_nullable_to_non_nullable
as double?,resources: null == resources ? _self._resources : resources // ignore: cast_nullable_to_non_nullable
as List<FloorResourceNode>,decorations: null == decorations ? _self._decorations : decorations // ignore: cast_nullable_to_non_nullable
as List<FloorDecorationItem>,
  ));
}


}

/// @nodoc
mixin _$ResourceAvailability {

 int get resourceId; String get code; String get name; SeatCategory get category; int? get capacity; String? get resourceTypeName; String? get zoneName; double? get pricePerHour; bool get selectable; AvailabilityStatus get state; bool get isOccupiedByMe;
/// Create a copy of ResourceAvailability
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResourceAvailabilityCopyWith<ResourceAvailability> get copyWith => _$ResourceAvailabilityCopyWithImpl<ResourceAvailability>(this as ResourceAvailability, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResourceAvailability&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.resourceTypeName, resourceTypeName) || other.resourceTypeName == resourceTypeName)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName)&&(identical(other.pricePerHour, pricePerHour) || other.pricePerHour == pricePerHour)&&(identical(other.selectable, selectable) || other.selectable == selectable)&&(identical(other.state, state) || other.state == state)&&(identical(other.isOccupiedByMe, isOccupiedByMe) || other.isOccupiedByMe == isOccupiedByMe));
}


@override
int get hashCode => Object.hash(runtimeType,resourceId,code,name,category,capacity,resourceTypeName,zoneName,pricePerHour,selectable,state,isOccupiedByMe);

@override
String toString() {
  return 'ResourceAvailability(resourceId: $resourceId, code: $code, name: $name, category: $category, capacity: $capacity, resourceTypeName: $resourceTypeName, zoneName: $zoneName, pricePerHour: $pricePerHour, selectable: $selectable, state: $state, isOccupiedByMe: $isOccupiedByMe)';
}


}

/// @nodoc
abstract mixin class $ResourceAvailabilityCopyWith<$Res>  {
  factory $ResourceAvailabilityCopyWith(ResourceAvailability value, $Res Function(ResourceAvailability) _then) = _$ResourceAvailabilityCopyWithImpl;
@useResult
$Res call({
 int resourceId, String code, String name, SeatCategory category, int? capacity, String? resourceTypeName, String? zoneName, double? pricePerHour, bool selectable, AvailabilityStatus state, bool isOccupiedByMe
});




}
/// @nodoc
class _$ResourceAvailabilityCopyWithImpl<$Res>
    implements $ResourceAvailabilityCopyWith<$Res> {
  _$ResourceAvailabilityCopyWithImpl(this._self, this._then);

  final ResourceAvailability _self;
  final $Res Function(ResourceAvailability) _then;

/// Create a copy of ResourceAvailability
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? resourceId = null,Object? code = null,Object? name = null,Object? category = null,Object? capacity = freezed,Object? resourceTypeName = freezed,Object? zoneName = freezed,Object? pricePerHour = freezed,Object? selectable = null,Object? state = null,Object? isOccupiedByMe = null,}) {
  return _then(_self.copyWith(
resourceId: null == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as SeatCategory,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,resourceTypeName: freezed == resourceTypeName ? _self.resourceTypeName : resourceTypeName // ignore: cast_nullable_to_non_nullable
as String?,zoneName: freezed == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String?,pricePerHour: freezed == pricePerHour ? _self.pricePerHour : pricePerHour // ignore: cast_nullable_to_non_nullable
as double?,selectable: null == selectable ? _self.selectable : selectable // ignore: cast_nullable_to_non_nullable
as bool,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as AvailabilityStatus,isOccupiedByMe: null == isOccupiedByMe ? _self.isOccupiedByMe : isOccupiedByMe // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ResourceAvailability].
extension ResourceAvailabilityPatterns on ResourceAvailability {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResourceAvailability value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResourceAvailability() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResourceAvailability value)  $default,){
final _that = this;
switch (_that) {
case _ResourceAvailability():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResourceAvailability value)?  $default,){
final _that = this;
switch (_that) {
case _ResourceAvailability() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int resourceId,  String code,  String name,  SeatCategory category,  int? capacity,  String? resourceTypeName,  String? zoneName,  double? pricePerHour,  bool selectable,  AvailabilityStatus state,  bool isOccupiedByMe)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResourceAvailability() when $default != null:
return $default(_that.resourceId,_that.code,_that.name,_that.category,_that.capacity,_that.resourceTypeName,_that.zoneName,_that.pricePerHour,_that.selectable,_that.state,_that.isOccupiedByMe);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int resourceId,  String code,  String name,  SeatCategory category,  int? capacity,  String? resourceTypeName,  String? zoneName,  double? pricePerHour,  bool selectable,  AvailabilityStatus state,  bool isOccupiedByMe)  $default,) {final _that = this;
switch (_that) {
case _ResourceAvailability():
return $default(_that.resourceId,_that.code,_that.name,_that.category,_that.capacity,_that.resourceTypeName,_that.zoneName,_that.pricePerHour,_that.selectable,_that.state,_that.isOccupiedByMe);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int resourceId,  String code,  String name,  SeatCategory category,  int? capacity,  String? resourceTypeName,  String? zoneName,  double? pricePerHour,  bool selectable,  AvailabilityStatus state,  bool isOccupiedByMe)?  $default,) {final _that = this;
switch (_that) {
case _ResourceAvailability() when $default != null:
return $default(_that.resourceId,_that.code,_that.name,_that.category,_that.capacity,_that.resourceTypeName,_that.zoneName,_that.pricePerHour,_that.selectable,_that.state,_that.isOccupiedByMe);case _:
  return null;

}
}

}

/// @nodoc


class _ResourceAvailability implements ResourceAvailability {
  const _ResourceAvailability({required this.resourceId, required this.code, required this.name, required this.category, this.capacity, this.resourceTypeName, this.zoneName, this.pricePerHour, this.selectable = true, this.state = AvailabilityStatus.available, this.isOccupiedByMe = false});
  

@override final  int resourceId;
@override final  String code;
@override final  String name;
@override final  SeatCategory category;
@override final  int? capacity;
@override final  String? resourceTypeName;
@override final  String? zoneName;
@override final  double? pricePerHour;
@override@JsonKey() final  bool selectable;
@override@JsonKey() final  AvailabilityStatus state;
@override@JsonKey() final  bool isOccupiedByMe;

/// Create a copy of ResourceAvailability
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResourceAvailabilityCopyWith<_ResourceAvailability> get copyWith => __$ResourceAvailabilityCopyWithImpl<_ResourceAvailability>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResourceAvailability&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.resourceTypeName, resourceTypeName) || other.resourceTypeName == resourceTypeName)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName)&&(identical(other.pricePerHour, pricePerHour) || other.pricePerHour == pricePerHour)&&(identical(other.selectable, selectable) || other.selectable == selectable)&&(identical(other.state, state) || other.state == state)&&(identical(other.isOccupiedByMe, isOccupiedByMe) || other.isOccupiedByMe == isOccupiedByMe));
}


@override
int get hashCode => Object.hash(runtimeType,resourceId,code,name,category,capacity,resourceTypeName,zoneName,pricePerHour,selectable,state,isOccupiedByMe);

@override
String toString() {
  return 'ResourceAvailability(resourceId: $resourceId, code: $code, name: $name, category: $category, capacity: $capacity, resourceTypeName: $resourceTypeName, zoneName: $zoneName, pricePerHour: $pricePerHour, selectable: $selectable, state: $state, isOccupiedByMe: $isOccupiedByMe)';
}


}

/// @nodoc
abstract mixin class _$ResourceAvailabilityCopyWith<$Res> implements $ResourceAvailabilityCopyWith<$Res> {
  factory _$ResourceAvailabilityCopyWith(_ResourceAvailability value, $Res Function(_ResourceAvailability) _then) = __$ResourceAvailabilityCopyWithImpl;
@override @useResult
$Res call({
 int resourceId, String code, String name, SeatCategory category, int? capacity, String? resourceTypeName, String? zoneName, double? pricePerHour, bool selectable, AvailabilityStatus state, bool isOccupiedByMe
});




}
/// @nodoc
class __$ResourceAvailabilityCopyWithImpl<$Res>
    implements _$ResourceAvailabilityCopyWith<$Res> {
  __$ResourceAvailabilityCopyWithImpl(this._self, this._then);

  final _ResourceAvailability _self;
  final $Res Function(_ResourceAvailability) _then;

/// Create a copy of ResourceAvailability
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? resourceId = null,Object? code = null,Object? name = null,Object? category = null,Object? capacity = freezed,Object? resourceTypeName = freezed,Object? zoneName = freezed,Object? pricePerHour = freezed,Object? selectable = null,Object? state = null,Object? isOccupiedByMe = null,}) {
  return _then(_ResourceAvailability(
resourceId: null == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as SeatCategory,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,resourceTypeName: freezed == resourceTypeName ? _self.resourceTypeName : resourceTypeName // ignore: cast_nullable_to_non_nullable
as String?,zoneName: freezed == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String?,pricePerHour: freezed == pricePerHour ? _self.pricePerHour : pricePerHour // ignore: cast_nullable_to_non_nullable
as double?,selectable: null == selectable ? _self.selectable : selectable // ignore: cast_nullable_to_non_nullable
as bool,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as AvailabilityStatus,isOccupiedByMe: null == isOccupiedByMe ? _self.isOccupiedByMe : isOccupiedByMe // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$PublicResourceDetail {

 int get id; String get code; String get name; SeatCategory get category; int? get capacity; double? get pricePerHour; String? get zoneName; String? get noiseLevel; String? get typeName; String? get typeDescription; List<String> get photos; int? get floorPlanId; String? get floorName; int? get floorNumber;
/// Create a copy of PublicResourceDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PublicResourceDetailCopyWith<PublicResourceDetail> get copyWith => _$PublicResourceDetailCopyWithImpl<PublicResourceDetail>(this as PublicResourceDetail, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PublicResourceDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.pricePerHour, pricePerHour) || other.pricePerHour == pricePerHour)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName)&&(identical(other.noiseLevel, noiseLevel) || other.noiseLevel == noiseLevel)&&(identical(other.typeName, typeName) || other.typeName == typeName)&&(identical(other.typeDescription, typeDescription) || other.typeDescription == typeDescription)&&const DeepCollectionEquality().equals(other.photos, photos)&&(identical(other.floorPlanId, floorPlanId) || other.floorPlanId == floorPlanId)&&(identical(other.floorName, floorName) || other.floorName == floorName)&&(identical(other.floorNumber, floorNumber) || other.floorNumber == floorNumber));
}


@override
int get hashCode => Object.hash(runtimeType,id,code,name,category,capacity,pricePerHour,zoneName,noiseLevel,typeName,typeDescription,const DeepCollectionEquality().hash(photos),floorPlanId,floorName,floorNumber);

@override
String toString() {
  return 'PublicResourceDetail(id: $id, code: $code, name: $name, category: $category, capacity: $capacity, pricePerHour: $pricePerHour, zoneName: $zoneName, noiseLevel: $noiseLevel, typeName: $typeName, typeDescription: $typeDescription, photos: $photos, floorPlanId: $floorPlanId, floorName: $floorName, floorNumber: $floorNumber)';
}


}

/// @nodoc
abstract mixin class $PublicResourceDetailCopyWith<$Res>  {
  factory $PublicResourceDetailCopyWith(PublicResourceDetail value, $Res Function(PublicResourceDetail) _then) = _$PublicResourceDetailCopyWithImpl;
@useResult
$Res call({
 int id, String code, String name, SeatCategory category, int? capacity, double? pricePerHour, String? zoneName, String? noiseLevel, String? typeName, String? typeDescription, List<String> photos, int? floorPlanId, String? floorName, int? floorNumber
});




}
/// @nodoc
class _$PublicResourceDetailCopyWithImpl<$Res>
    implements $PublicResourceDetailCopyWith<$Res> {
  _$PublicResourceDetailCopyWithImpl(this._self, this._then);

  final PublicResourceDetail _self;
  final $Res Function(PublicResourceDetail) _then;

/// Create a copy of PublicResourceDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? name = null,Object? category = null,Object? capacity = freezed,Object? pricePerHour = freezed,Object? zoneName = freezed,Object? noiseLevel = freezed,Object? typeName = freezed,Object? typeDescription = freezed,Object? photos = null,Object? floorPlanId = freezed,Object? floorName = freezed,Object? floorNumber = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as SeatCategory,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,pricePerHour: freezed == pricePerHour ? _self.pricePerHour : pricePerHour // ignore: cast_nullable_to_non_nullable
as double?,zoneName: freezed == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String?,noiseLevel: freezed == noiseLevel ? _self.noiseLevel : noiseLevel // ignore: cast_nullable_to_non_nullable
as String?,typeName: freezed == typeName ? _self.typeName : typeName // ignore: cast_nullable_to_non_nullable
as String?,typeDescription: freezed == typeDescription ? _self.typeDescription : typeDescription // ignore: cast_nullable_to_non_nullable
as String?,photos: null == photos ? _self.photos : photos // ignore: cast_nullable_to_non_nullable
as List<String>,floorPlanId: freezed == floorPlanId ? _self.floorPlanId : floorPlanId // ignore: cast_nullable_to_non_nullable
as int?,floorName: freezed == floorName ? _self.floorName : floorName // ignore: cast_nullable_to_non_nullable
as String?,floorNumber: freezed == floorNumber ? _self.floorNumber : floorNumber // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PublicResourceDetail].
extension PublicResourceDetailPatterns on PublicResourceDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PublicResourceDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PublicResourceDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PublicResourceDetail value)  $default,){
final _that = this;
switch (_that) {
case _PublicResourceDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PublicResourceDetail value)?  $default,){
final _that = this;
switch (_that) {
case _PublicResourceDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String code,  String name,  SeatCategory category,  int? capacity,  double? pricePerHour,  String? zoneName,  String? noiseLevel,  String? typeName,  String? typeDescription,  List<String> photos,  int? floorPlanId,  String? floorName,  int? floorNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PublicResourceDetail() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.category,_that.capacity,_that.pricePerHour,_that.zoneName,_that.noiseLevel,_that.typeName,_that.typeDescription,_that.photos,_that.floorPlanId,_that.floorName,_that.floorNumber);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String code,  String name,  SeatCategory category,  int? capacity,  double? pricePerHour,  String? zoneName,  String? noiseLevel,  String? typeName,  String? typeDescription,  List<String> photos,  int? floorPlanId,  String? floorName,  int? floorNumber)  $default,) {final _that = this;
switch (_that) {
case _PublicResourceDetail():
return $default(_that.id,_that.code,_that.name,_that.category,_that.capacity,_that.pricePerHour,_that.zoneName,_that.noiseLevel,_that.typeName,_that.typeDescription,_that.photos,_that.floorPlanId,_that.floorName,_that.floorNumber);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String code,  String name,  SeatCategory category,  int? capacity,  double? pricePerHour,  String? zoneName,  String? noiseLevel,  String? typeName,  String? typeDescription,  List<String> photos,  int? floorPlanId,  String? floorName,  int? floorNumber)?  $default,) {final _that = this;
switch (_that) {
case _PublicResourceDetail() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.category,_that.capacity,_that.pricePerHour,_that.zoneName,_that.noiseLevel,_that.typeName,_that.typeDescription,_that.photos,_that.floorPlanId,_that.floorName,_that.floorNumber);case _:
  return null;

}
}

}

/// @nodoc


class _PublicResourceDetail implements PublicResourceDetail {
  const _PublicResourceDetail({required this.id, required this.code, required this.name, required this.category, this.capacity, this.pricePerHour, this.zoneName, this.noiseLevel, this.typeName, this.typeDescription, final  List<String> photos = const <String>[], this.floorPlanId, this.floorName, this.floorNumber}): _photos = photos;
  

@override final  int id;
@override final  String code;
@override final  String name;
@override final  SeatCategory category;
@override final  int? capacity;
@override final  double? pricePerHour;
@override final  String? zoneName;
@override final  String? noiseLevel;
@override final  String? typeName;
@override final  String? typeDescription;
 final  List<String> _photos;
@override@JsonKey() List<String> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}

@override final  int? floorPlanId;
@override final  String? floorName;
@override final  int? floorNumber;

/// Create a copy of PublicResourceDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PublicResourceDetailCopyWith<_PublicResourceDetail> get copyWith => __$PublicResourceDetailCopyWithImpl<_PublicResourceDetail>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PublicResourceDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.pricePerHour, pricePerHour) || other.pricePerHour == pricePerHour)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName)&&(identical(other.noiseLevel, noiseLevel) || other.noiseLevel == noiseLevel)&&(identical(other.typeName, typeName) || other.typeName == typeName)&&(identical(other.typeDescription, typeDescription) || other.typeDescription == typeDescription)&&const DeepCollectionEquality().equals(other._photos, _photos)&&(identical(other.floorPlanId, floorPlanId) || other.floorPlanId == floorPlanId)&&(identical(other.floorName, floorName) || other.floorName == floorName)&&(identical(other.floorNumber, floorNumber) || other.floorNumber == floorNumber));
}


@override
int get hashCode => Object.hash(runtimeType,id,code,name,category,capacity,pricePerHour,zoneName,noiseLevel,typeName,typeDescription,const DeepCollectionEquality().hash(_photos),floorPlanId,floorName,floorNumber);

@override
String toString() {
  return 'PublicResourceDetail(id: $id, code: $code, name: $name, category: $category, capacity: $capacity, pricePerHour: $pricePerHour, zoneName: $zoneName, noiseLevel: $noiseLevel, typeName: $typeName, typeDescription: $typeDescription, photos: $photos, floorPlanId: $floorPlanId, floorName: $floorName, floorNumber: $floorNumber)';
}


}

/// @nodoc
abstract mixin class _$PublicResourceDetailCopyWith<$Res> implements $PublicResourceDetailCopyWith<$Res> {
  factory _$PublicResourceDetailCopyWith(_PublicResourceDetail value, $Res Function(_PublicResourceDetail) _then) = __$PublicResourceDetailCopyWithImpl;
@override @useResult
$Res call({
 int id, String code, String name, SeatCategory category, int? capacity, double? pricePerHour, String? zoneName, String? noiseLevel, String? typeName, String? typeDescription, List<String> photos, int? floorPlanId, String? floorName, int? floorNumber
});




}
/// @nodoc
class __$PublicResourceDetailCopyWithImpl<$Res>
    implements _$PublicResourceDetailCopyWith<$Res> {
  __$PublicResourceDetailCopyWithImpl(this._self, this._then);

  final _PublicResourceDetail _self;
  final $Res Function(_PublicResourceDetail) _then;

/// Create a copy of PublicResourceDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? name = null,Object? category = null,Object? capacity = freezed,Object? pricePerHour = freezed,Object? zoneName = freezed,Object? noiseLevel = freezed,Object? typeName = freezed,Object? typeDescription = freezed,Object? photos = null,Object? floorPlanId = freezed,Object? floorName = freezed,Object? floorNumber = freezed,}) {
  return _then(_PublicResourceDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as SeatCategory,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int?,pricePerHour: freezed == pricePerHour ? _self.pricePerHour : pricePerHour // ignore: cast_nullable_to_non_nullable
as double?,zoneName: freezed == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String?,noiseLevel: freezed == noiseLevel ? _self.noiseLevel : noiseLevel // ignore: cast_nullable_to_non_nullable
as String?,typeName: freezed == typeName ? _self.typeName : typeName // ignore: cast_nullable_to_non_nullable
as String?,typeDescription: freezed == typeDescription ? _self.typeDescription : typeDescription // ignore: cast_nullable_to_non_nullable
as String?,photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<String>,floorPlanId: freezed == floorPlanId ? _self.floorPlanId : floorPlanId // ignore: cast_nullable_to_non_nullable
as int?,floorName: freezed == floorName ? _self.floorName : floorName // ignore: cast_nullable_to_non_nullable
as String?,floorNumber: freezed == floorNumber ? _self.floorNumber : floorNumber // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc
mixin _$AvailabilitySseEvent {

 int? get workspaceId; int? get resourceId; AvailabilityStatus? get state; String? get eventType;
/// Create a copy of AvailabilitySseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AvailabilitySseEventCopyWith<AvailabilitySseEvent> get copyWith => _$AvailabilitySseEventCopyWithImpl<AvailabilitySseEvent>(this as AvailabilitySseEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AvailabilitySseEvent&&(identical(other.workspaceId, workspaceId) || other.workspaceId == workspaceId)&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.state, state) || other.state == state)&&(identical(other.eventType, eventType) || other.eventType == eventType));
}


@override
int get hashCode => Object.hash(runtimeType,workspaceId,resourceId,state,eventType);

@override
String toString() {
  return 'AvailabilitySseEvent(workspaceId: $workspaceId, resourceId: $resourceId, state: $state, eventType: $eventType)';
}


}

/// @nodoc
abstract mixin class $AvailabilitySseEventCopyWith<$Res>  {
  factory $AvailabilitySseEventCopyWith(AvailabilitySseEvent value, $Res Function(AvailabilitySseEvent) _then) = _$AvailabilitySseEventCopyWithImpl;
@useResult
$Res call({
 int? workspaceId, int? resourceId, AvailabilityStatus? state, String? eventType
});




}
/// @nodoc
class _$AvailabilitySseEventCopyWithImpl<$Res>
    implements $AvailabilitySseEventCopyWith<$Res> {
  _$AvailabilitySseEventCopyWithImpl(this._self, this._then);

  final AvailabilitySseEvent _self;
  final $Res Function(AvailabilitySseEvent) _then;

/// Create a copy of AvailabilitySseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workspaceId = freezed,Object? resourceId = freezed,Object? state = freezed,Object? eventType = freezed,}) {
  return _then(_self.copyWith(
workspaceId: freezed == workspaceId ? _self.workspaceId : workspaceId // ignore: cast_nullable_to_non_nullable
as int?,resourceId: freezed == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as int?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as AvailabilityStatus?,eventType: freezed == eventType ? _self.eventType : eventType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AvailabilitySseEvent].
extension AvailabilitySseEventPatterns on AvailabilitySseEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AvailabilitySseEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AvailabilitySseEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AvailabilitySseEvent value)  $default,){
final _that = this;
switch (_that) {
case _AvailabilitySseEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AvailabilitySseEvent value)?  $default,){
final _that = this;
switch (_that) {
case _AvailabilitySseEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? workspaceId,  int? resourceId,  AvailabilityStatus? state,  String? eventType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AvailabilitySseEvent() when $default != null:
return $default(_that.workspaceId,_that.resourceId,_that.state,_that.eventType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? workspaceId,  int? resourceId,  AvailabilityStatus? state,  String? eventType)  $default,) {final _that = this;
switch (_that) {
case _AvailabilitySseEvent():
return $default(_that.workspaceId,_that.resourceId,_that.state,_that.eventType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? workspaceId,  int? resourceId,  AvailabilityStatus? state,  String? eventType)?  $default,) {final _that = this;
switch (_that) {
case _AvailabilitySseEvent() when $default != null:
return $default(_that.workspaceId,_that.resourceId,_that.state,_that.eventType);case _:
  return null;

}
}

}

/// @nodoc


class _AvailabilitySseEvent implements AvailabilitySseEvent {
  const _AvailabilitySseEvent({this.workspaceId, this.resourceId, this.state, this.eventType});
  

@override final  int? workspaceId;
@override final  int? resourceId;
@override final  AvailabilityStatus? state;
@override final  String? eventType;

/// Create a copy of AvailabilitySseEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AvailabilitySseEventCopyWith<_AvailabilitySseEvent> get copyWith => __$AvailabilitySseEventCopyWithImpl<_AvailabilitySseEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AvailabilitySseEvent&&(identical(other.workspaceId, workspaceId) || other.workspaceId == workspaceId)&&(identical(other.resourceId, resourceId) || other.resourceId == resourceId)&&(identical(other.state, state) || other.state == state)&&(identical(other.eventType, eventType) || other.eventType == eventType));
}


@override
int get hashCode => Object.hash(runtimeType,workspaceId,resourceId,state,eventType);

@override
String toString() {
  return 'AvailabilitySseEvent(workspaceId: $workspaceId, resourceId: $resourceId, state: $state, eventType: $eventType)';
}


}

/// @nodoc
abstract mixin class _$AvailabilitySseEventCopyWith<$Res> implements $AvailabilitySseEventCopyWith<$Res> {
  factory _$AvailabilitySseEventCopyWith(_AvailabilitySseEvent value, $Res Function(_AvailabilitySseEvent) _then) = __$AvailabilitySseEventCopyWithImpl;
@override @useResult
$Res call({
 int? workspaceId, int? resourceId, AvailabilityStatus? state, String? eventType
});




}
/// @nodoc
class __$AvailabilitySseEventCopyWithImpl<$Res>
    implements _$AvailabilitySseEventCopyWith<$Res> {
  __$AvailabilitySseEventCopyWithImpl(this._self, this._then);

  final _AvailabilitySseEvent _self;
  final $Res Function(_AvailabilitySseEvent) _then;

/// Create a copy of AvailabilitySseEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workspaceId = freezed,Object? resourceId = freezed,Object? state = freezed,Object? eventType = freezed,}) {
  return _then(_AvailabilitySseEvent(
workspaceId: freezed == workspaceId ? _self.workspaceId : workspaceId // ignore: cast_nullable_to_non_nullable
as int?,resourceId: freezed == resourceId ? _self.resourceId : resourceId // ignore: cast_nullable_to_non_nullable
as int?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as AvailabilityStatus?,eventType: freezed == eventType ? _self.eventType : eventType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
