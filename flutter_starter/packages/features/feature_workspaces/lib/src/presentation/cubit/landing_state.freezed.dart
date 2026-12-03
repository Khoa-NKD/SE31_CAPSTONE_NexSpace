// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'landing_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LandingState {

 bool get isLoading; List<WorkspaceSummary> get featured; List<WorkspaceSummary> get recommended; List<WorkspaceSummary> get explore; WorkspacePersonalPreferences? get preferences; WorkspaceSuggestions? get suggestions; bool get isLoadingSuggestions; bool get isLocatingNearby; String? get errorMessage;
/// Create a copy of LandingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LandingStateCopyWith<LandingState> get copyWith => _$LandingStateCopyWithImpl<LandingState>(this as LandingState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LandingState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.featured, featured)&&const DeepCollectionEquality().equals(other.recommended, recommended)&&const DeepCollectionEquality().equals(other.explore, explore)&&(identical(other.preferences, preferences) || other.preferences == preferences)&&(identical(other.suggestions, suggestions) || other.suggestions == suggestions)&&(identical(other.isLoadingSuggestions, isLoadingSuggestions) || other.isLoadingSuggestions == isLoadingSuggestions)&&(identical(other.isLocatingNearby, isLocatingNearby) || other.isLocatingNearby == isLocatingNearby)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(featured),const DeepCollectionEquality().hash(recommended),const DeepCollectionEquality().hash(explore),preferences,suggestions,isLoadingSuggestions,isLocatingNearby,errorMessage);

@override
String toString() {
  return 'LandingState(isLoading: $isLoading, featured: $featured, recommended: $recommended, explore: $explore, preferences: $preferences, suggestions: $suggestions, isLoadingSuggestions: $isLoadingSuggestions, isLocatingNearby: $isLocatingNearby, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $LandingStateCopyWith<$Res>  {
  factory $LandingStateCopyWith(LandingState value, $Res Function(LandingState) _then) = _$LandingStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<WorkspaceSummary> featured, List<WorkspaceSummary> recommended, List<WorkspaceSummary> explore, WorkspacePersonalPreferences? preferences, WorkspaceSuggestions? suggestions, bool isLoadingSuggestions, bool isLocatingNearby, String? errorMessage
});


$WorkspacePersonalPreferencesCopyWith<$Res>? get preferences;$WorkspaceSuggestionsCopyWith<$Res>? get suggestions;

}
/// @nodoc
class _$LandingStateCopyWithImpl<$Res>
    implements $LandingStateCopyWith<$Res> {
  _$LandingStateCopyWithImpl(this._self, this._then);

  final LandingState _self;
  final $Res Function(LandingState) _then;

/// Create a copy of LandingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? featured = null,Object? recommended = null,Object? explore = null,Object? preferences = freezed,Object? suggestions = freezed,Object? isLoadingSuggestions = null,Object? isLocatingNearby = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,featured: null == featured ? _self.featured : featured // ignore: cast_nullable_to_non_nullable
as List<WorkspaceSummary>,recommended: null == recommended ? _self.recommended : recommended // ignore: cast_nullable_to_non_nullable
as List<WorkspaceSummary>,explore: null == explore ? _self.explore : explore // ignore: cast_nullable_to_non_nullable
as List<WorkspaceSummary>,preferences: freezed == preferences ? _self.preferences : preferences // ignore: cast_nullable_to_non_nullable
as WorkspacePersonalPreferences?,suggestions: freezed == suggestions ? _self.suggestions : suggestions // ignore: cast_nullable_to_non_nullable
as WorkspaceSuggestions?,isLoadingSuggestions: null == isLoadingSuggestions ? _self.isLoadingSuggestions : isLoadingSuggestions // ignore: cast_nullable_to_non_nullable
as bool,isLocatingNearby: null == isLocatingNearby ? _self.isLocatingNearby : isLocatingNearby // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of LandingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkspacePersonalPreferencesCopyWith<$Res>? get preferences {
    if (_self.preferences == null) {
    return null;
  }

  return $WorkspacePersonalPreferencesCopyWith<$Res>(_self.preferences!, (value) {
    return _then(_self.copyWith(preferences: value));
  });
}/// Create a copy of LandingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkspaceSuggestionsCopyWith<$Res>? get suggestions {
    if (_self.suggestions == null) {
    return null;
  }

  return $WorkspaceSuggestionsCopyWith<$Res>(_self.suggestions!, (value) {
    return _then(_self.copyWith(suggestions: value));
  });
}
}


/// Adds pattern-matching-related methods to [LandingState].
extension LandingStatePatterns on LandingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LandingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LandingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LandingState value)  $default,){
final _that = this;
switch (_that) {
case _LandingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LandingState value)?  $default,){
final _that = this;
switch (_that) {
case _LandingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<WorkspaceSummary> featured,  List<WorkspaceSummary> recommended,  List<WorkspaceSummary> explore,  WorkspacePersonalPreferences? preferences,  WorkspaceSuggestions? suggestions,  bool isLoadingSuggestions,  bool isLocatingNearby,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LandingState() when $default != null:
return $default(_that.isLoading,_that.featured,_that.recommended,_that.explore,_that.preferences,_that.suggestions,_that.isLoadingSuggestions,_that.isLocatingNearby,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<WorkspaceSummary> featured,  List<WorkspaceSummary> recommended,  List<WorkspaceSummary> explore,  WorkspacePersonalPreferences? preferences,  WorkspaceSuggestions? suggestions,  bool isLoadingSuggestions,  bool isLocatingNearby,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _LandingState():
return $default(_that.isLoading,_that.featured,_that.recommended,_that.explore,_that.preferences,_that.suggestions,_that.isLoadingSuggestions,_that.isLocatingNearby,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<WorkspaceSummary> featured,  List<WorkspaceSummary> recommended,  List<WorkspaceSummary> explore,  WorkspacePersonalPreferences? preferences,  WorkspaceSuggestions? suggestions,  bool isLoadingSuggestions,  bool isLocatingNearby,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _LandingState() when $default != null:
return $default(_that.isLoading,_that.featured,_that.recommended,_that.explore,_that.preferences,_that.suggestions,_that.isLoadingSuggestions,_that.isLocatingNearby,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _LandingState implements LandingState {
  const _LandingState({this.isLoading = false, final  List<WorkspaceSummary> featured = const <WorkspaceSummary>[], final  List<WorkspaceSummary> recommended = const <WorkspaceSummary>[], final  List<WorkspaceSummary> explore = const <WorkspaceSummary>[], this.preferences, this.suggestions, this.isLoadingSuggestions = false, this.isLocatingNearby = false, this.errorMessage}): _featured = featured,_recommended = recommended,_explore = explore;
  

@override@JsonKey() final  bool isLoading;
 final  List<WorkspaceSummary> _featured;
@override@JsonKey() List<WorkspaceSummary> get featured {
  if (_featured is EqualUnmodifiableListView) return _featured;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_featured);
}

 final  List<WorkspaceSummary> _recommended;
@override@JsonKey() List<WorkspaceSummary> get recommended {
  if (_recommended is EqualUnmodifiableListView) return _recommended;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recommended);
}

 final  List<WorkspaceSummary> _explore;
@override@JsonKey() List<WorkspaceSummary> get explore {
  if (_explore is EqualUnmodifiableListView) return _explore;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_explore);
}

@override final  WorkspacePersonalPreferences? preferences;
@override final  WorkspaceSuggestions? suggestions;
@override@JsonKey() final  bool isLoadingSuggestions;
@override@JsonKey() final  bool isLocatingNearby;
@override final  String? errorMessage;

/// Create a copy of LandingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LandingStateCopyWith<_LandingState> get copyWith => __$LandingStateCopyWithImpl<_LandingState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LandingState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._featured, _featured)&&const DeepCollectionEquality().equals(other._recommended, _recommended)&&const DeepCollectionEquality().equals(other._explore, _explore)&&(identical(other.preferences, preferences) || other.preferences == preferences)&&(identical(other.suggestions, suggestions) || other.suggestions == suggestions)&&(identical(other.isLoadingSuggestions, isLoadingSuggestions) || other.isLoadingSuggestions == isLoadingSuggestions)&&(identical(other.isLocatingNearby, isLocatingNearby) || other.isLocatingNearby == isLocatingNearby)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_featured),const DeepCollectionEquality().hash(_recommended),const DeepCollectionEquality().hash(_explore),preferences,suggestions,isLoadingSuggestions,isLocatingNearby,errorMessage);

@override
String toString() {
  return 'LandingState(isLoading: $isLoading, featured: $featured, recommended: $recommended, explore: $explore, preferences: $preferences, suggestions: $suggestions, isLoadingSuggestions: $isLoadingSuggestions, isLocatingNearby: $isLocatingNearby, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$LandingStateCopyWith<$Res> implements $LandingStateCopyWith<$Res> {
  factory _$LandingStateCopyWith(_LandingState value, $Res Function(_LandingState) _then) = __$LandingStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<WorkspaceSummary> featured, List<WorkspaceSummary> recommended, List<WorkspaceSummary> explore, WorkspacePersonalPreferences? preferences, WorkspaceSuggestions? suggestions, bool isLoadingSuggestions, bool isLocatingNearby, String? errorMessage
});


@override $WorkspacePersonalPreferencesCopyWith<$Res>? get preferences;@override $WorkspaceSuggestionsCopyWith<$Res>? get suggestions;

}
/// @nodoc
class __$LandingStateCopyWithImpl<$Res>
    implements _$LandingStateCopyWith<$Res> {
  __$LandingStateCopyWithImpl(this._self, this._then);

  final _LandingState _self;
  final $Res Function(_LandingState) _then;

/// Create a copy of LandingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? featured = null,Object? recommended = null,Object? explore = null,Object? preferences = freezed,Object? suggestions = freezed,Object? isLoadingSuggestions = null,Object? isLocatingNearby = null,Object? errorMessage = freezed,}) {
  return _then(_LandingState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,featured: null == featured ? _self._featured : featured // ignore: cast_nullable_to_non_nullable
as List<WorkspaceSummary>,recommended: null == recommended ? _self._recommended : recommended // ignore: cast_nullable_to_non_nullable
as List<WorkspaceSummary>,explore: null == explore ? _self._explore : explore // ignore: cast_nullable_to_non_nullable
as List<WorkspaceSummary>,preferences: freezed == preferences ? _self.preferences : preferences // ignore: cast_nullable_to_non_nullable
as WorkspacePersonalPreferences?,suggestions: freezed == suggestions ? _self.suggestions : suggestions // ignore: cast_nullable_to_non_nullable
as WorkspaceSuggestions?,isLoadingSuggestions: null == isLoadingSuggestions ? _self.isLoadingSuggestions : isLoadingSuggestions // ignore: cast_nullable_to_non_nullable
as bool,isLocatingNearby: null == isLocatingNearby ? _self.isLocatingNearby : isLocatingNearby // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of LandingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkspacePersonalPreferencesCopyWith<$Res>? get preferences {
    if (_self.preferences == null) {
    return null;
  }

  return $WorkspacePersonalPreferencesCopyWith<$Res>(_self.preferences!, (value) {
    return _then(_self.copyWith(preferences: value));
  });
}/// Create a copy of LandingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkspaceSuggestionsCopyWith<$Res>? get suggestions {
    if (_self.suggestions == null) {
    return null;
  }

  return $WorkspaceSuggestionsCopyWith<$Res>(_self.suggestions!, (value) {
    return _then(_self.copyWith(suggestions: value));
  });
}
}

// dart format on
