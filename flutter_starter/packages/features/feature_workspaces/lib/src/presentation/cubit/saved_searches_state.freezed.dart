// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'saved_searches_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SavedSearchesState {

 bool get isLoading; List<SavedSearchFilter> get items; String? get errorMessage;
/// Create a copy of SavedSearchesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedSearchesStateCopyWith<SavedSearchesState> get copyWith => _$SavedSearchesStateCopyWithImpl<SavedSearchesState>(this as SavedSearchesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedSearchesState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(items),errorMessage);

@override
String toString() {
  return 'SavedSearchesState(isLoading: $isLoading, items: $items, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $SavedSearchesStateCopyWith<$Res>  {
  factory $SavedSearchesStateCopyWith(SavedSearchesState value, $Res Function(SavedSearchesState) _then) = _$SavedSearchesStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<SavedSearchFilter> items, String? errorMessage
});




}
/// @nodoc
class _$SavedSearchesStateCopyWithImpl<$Res>
    implements $SavedSearchesStateCopyWith<$Res> {
  _$SavedSearchesStateCopyWithImpl(this._self, this._then);

  final SavedSearchesState _self;
  final $Res Function(SavedSearchesState) _then;

/// Create a copy of SavedSearchesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? items = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<SavedSearchFilter>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SavedSearchesState].
extension SavedSearchesStatePatterns on SavedSearchesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SavedSearchesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SavedSearchesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SavedSearchesState value)  $default,){
final _that = this;
switch (_that) {
case _SavedSearchesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SavedSearchesState value)?  $default,){
final _that = this;
switch (_that) {
case _SavedSearchesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<SavedSearchFilter> items,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SavedSearchesState() when $default != null:
return $default(_that.isLoading,_that.items,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<SavedSearchFilter> items,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _SavedSearchesState():
return $default(_that.isLoading,_that.items,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<SavedSearchFilter> items,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _SavedSearchesState() when $default != null:
return $default(_that.isLoading,_that.items,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _SavedSearchesState implements SavedSearchesState {
  const _SavedSearchesState({this.isLoading = false, final  List<SavedSearchFilter> items = const <SavedSearchFilter>[], this.errorMessage}): _items = items;
  

@override@JsonKey() final  bool isLoading;
 final  List<SavedSearchFilter> _items;
@override@JsonKey() List<SavedSearchFilter> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  String? errorMessage;

/// Create a copy of SavedSearchesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavedSearchesStateCopyWith<_SavedSearchesState> get copyWith => __$SavedSearchesStateCopyWithImpl<_SavedSearchesState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavedSearchesState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_items),errorMessage);

@override
String toString() {
  return 'SavedSearchesState(isLoading: $isLoading, items: $items, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$SavedSearchesStateCopyWith<$Res> implements $SavedSearchesStateCopyWith<$Res> {
  factory _$SavedSearchesStateCopyWith(_SavedSearchesState value, $Res Function(_SavedSearchesState) _then) = __$SavedSearchesStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<SavedSearchFilter> items, String? errorMessage
});




}
/// @nodoc
class __$SavedSearchesStateCopyWithImpl<$Res>
    implements _$SavedSearchesStateCopyWith<$Res> {
  __$SavedSearchesStateCopyWithImpl(this._self, this._then);

  final _SavedSearchesState _self;
  final $Res Function(_SavedSearchesState) _then;

/// Create a copy of SavedSearchesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? items = null,Object? errorMessage = freezed,}) {
  return _then(_SavedSearchesState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<SavedSearchFilter>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
