// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favorite_ids_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FavoriteIdsState {

 Set<int> get favoriteIds; Set<int> get busyIds; bool get isLoading; String? get errorMessage;
/// Create a copy of FavoriteIdsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavoriteIdsStateCopyWith<FavoriteIdsState> get copyWith => _$FavoriteIdsStateCopyWithImpl<FavoriteIdsState>(this as FavoriteIdsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoriteIdsState&&const DeepCollectionEquality().equals(other.favoriteIds, favoriteIds)&&const DeepCollectionEquality().equals(other.busyIds, busyIds)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(favoriteIds),const DeepCollectionEquality().hash(busyIds),isLoading,errorMessage);

@override
String toString() {
  return 'FavoriteIdsState(favoriteIds: $favoriteIds, busyIds: $busyIds, isLoading: $isLoading, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $FavoriteIdsStateCopyWith<$Res>  {
  factory $FavoriteIdsStateCopyWith(FavoriteIdsState value, $Res Function(FavoriteIdsState) _then) = _$FavoriteIdsStateCopyWithImpl;
@useResult
$Res call({
 Set<int> favoriteIds, Set<int> busyIds, bool isLoading, String? errorMessage
});




}
/// @nodoc
class _$FavoriteIdsStateCopyWithImpl<$Res>
    implements $FavoriteIdsStateCopyWith<$Res> {
  _$FavoriteIdsStateCopyWithImpl(this._self, this._then);

  final FavoriteIdsState _self;
  final $Res Function(FavoriteIdsState) _then;

/// Create a copy of FavoriteIdsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? favoriteIds = null,Object? busyIds = null,Object? isLoading = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
favoriteIds: null == favoriteIds ? _self.favoriteIds : favoriteIds // ignore: cast_nullable_to_non_nullable
as Set<int>,busyIds: null == busyIds ? _self.busyIds : busyIds // ignore: cast_nullable_to_non_nullable
as Set<int>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FavoriteIdsState].
extension FavoriteIdsStatePatterns on FavoriteIdsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FavoriteIdsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FavoriteIdsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FavoriteIdsState value)  $default,){
final _that = this;
switch (_that) {
case _FavoriteIdsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FavoriteIdsState value)?  $default,){
final _that = this;
switch (_that) {
case _FavoriteIdsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Set<int> favoriteIds,  Set<int> busyIds,  bool isLoading,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FavoriteIdsState() when $default != null:
return $default(_that.favoriteIds,_that.busyIds,_that.isLoading,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Set<int> favoriteIds,  Set<int> busyIds,  bool isLoading,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _FavoriteIdsState():
return $default(_that.favoriteIds,_that.busyIds,_that.isLoading,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Set<int> favoriteIds,  Set<int> busyIds,  bool isLoading,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _FavoriteIdsState() when $default != null:
return $default(_that.favoriteIds,_that.busyIds,_that.isLoading,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _FavoriteIdsState implements FavoriteIdsState {
  const _FavoriteIdsState({final  Set<int> favoriteIds = const <int>{}, final  Set<int> busyIds = const <int>{}, this.isLoading = false, this.errorMessage}): _favoriteIds = favoriteIds,_busyIds = busyIds;
  

 final  Set<int> _favoriteIds;
@override@JsonKey() Set<int> get favoriteIds {
  if (_favoriteIds is EqualUnmodifiableSetView) return _favoriteIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_favoriteIds);
}

 final  Set<int> _busyIds;
@override@JsonKey() Set<int> get busyIds {
  if (_busyIds is EqualUnmodifiableSetView) return _busyIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_busyIds);
}

@override@JsonKey() final  bool isLoading;
@override final  String? errorMessage;

/// Create a copy of FavoriteIdsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavoriteIdsStateCopyWith<_FavoriteIdsState> get copyWith => __$FavoriteIdsStateCopyWithImpl<_FavoriteIdsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavoriteIdsState&&const DeepCollectionEquality().equals(other._favoriteIds, _favoriteIds)&&const DeepCollectionEquality().equals(other._busyIds, _busyIds)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_favoriteIds),const DeepCollectionEquality().hash(_busyIds),isLoading,errorMessage);

@override
String toString() {
  return 'FavoriteIdsState(favoriteIds: $favoriteIds, busyIds: $busyIds, isLoading: $isLoading, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$FavoriteIdsStateCopyWith<$Res> implements $FavoriteIdsStateCopyWith<$Res> {
  factory _$FavoriteIdsStateCopyWith(_FavoriteIdsState value, $Res Function(_FavoriteIdsState) _then) = __$FavoriteIdsStateCopyWithImpl;
@override @useResult
$Res call({
 Set<int> favoriteIds, Set<int> busyIds, bool isLoading, String? errorMessage
});




}
/// @nodoc
class __$FavoriteIdsStateCopyWithImpl<$Res>
    implements _$FavoriteIdsStateCopyWith<$Res> {
  __$FavoriteIdsStateCopyWithImpl(this._self, this._then);

  final _FavoriteIdsState _self;
  final $Res Function(_FavoriteIdsState) _then;

/// Create a copy of FavoriteIdsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? favoriteIds = null,Object? busyIds = null,Object? isLoading = null,Object? errorMessage = freezed,}) {
  return _then(_FavoriteIdsState(
favoriteIds: null == favoriteIds ? _self._favoriteIds : favoriteIds // ignore: cast_nullable_to_non_nullable
as Set<int>,busyIds: null == busyIds ? _self._busyIds : busyIds // ignore: cast_nullable_to_non_nullable
as Set<int>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
