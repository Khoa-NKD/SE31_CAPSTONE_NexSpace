// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'nexbot_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NexBotState {

 List<NexBotChatEntry> get messages; bool get isThinking; int? get workspaceId; String? get currentPath; String? get errorMessage;
/// Create a copy of NexBotState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NexBotStateCopyWith<NexBotState> get copyWith => _$NexBotStateCopyWithImpl<NexBotState>(this as NexBotState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NexBotState&&const DeepCollectionEquality().equals(other.messages, messages)&&(identical(other.isThinking, isThinking) || other.isThinking == isThinking)&&(identical(other.workspaceId, workspaceId) || other.workspaceId == workspaceId)&&(identical(other.currentPath, currentPath) || other.currentPath == currentPath)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(messages),isThinking,workspaceId,currentPath,errorMessage);

@override
String toString() {
  return 'NexBotState(messages: $messages, isThinking: $isThinking, workspaceId: $workspaceId, currentPath: $currentPath, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $NexBotStateCopyWith<$Res>  {
  factory $NexBotStateCopyWith(NexBotState value, $Res Function(NexBotState) _then) = _$NexBotStateCopyWithImpl;
@useResult
$Res call({
 List<NexBotChatEntry> messages, bool isThinking, int? workspaceId, String? currentPath, String? errorMessage
});




}
/// @nodoc
class _$NexBotStateCopyWithImpl<$Res>
    implements $NexBotStateCopyWith<$Res> {
  _$NexBotStateCopyWithImpl(this._self, this._then);

  final NexBotState _self;
  final $Res Function(NexBotState) _then;

/// Create a copy of NexBotState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? messages = null,Object? isThinking = null,Object? workspaceId = freezed,Object? currentPath = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<NexBotChatEntry>,isThinking: null == isThinking ? _self.isThinking : isThinking // ignore: cast_nullable_to_non_nullable
as bool,workspaceId: freezed == workspaceId ? _self.workspaceId : workspaceId // ignore: cast_nullable_to_non_nullable
as int?,currentPath: freezed == currentPath ? _self.currentPath : currentPath // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NexBotState].
extension NexBotStatePatterns on NexBotState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NexBotState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NexBotState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NexBotState value)  $default,){
final _that = this;
switch (_that) {
case _NexBotState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NexBotState value)?  $default,){
final _that = this;
switch (_that) {
case _NexBotState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<NexBotChatEntry> messages,  bool isThinking,  int? workspaceId,  String? currentPath,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NexBotState() when $default != null:
return $default(_that.messages,_that.isThinking,_that.workspaceId,_that.currentPath,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<NexBotChatEntry> messages,  bool isThinking,  int? workspaceId,  String? currentPath,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _NexBotState():
return $default(_that.messages,_that.isThinking,_that.workspaceId,_that.currentPath,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<NexBotChatEntry> messages,  bool isThinking,  int? workspaceId,  String? currentPath,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _NexBotState() when $default != null:
return $default(_that.messages,_that.isThinking,_that.workspaceId,_that.currentPath,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _NexBotState implements NexBotState {
  const _NexBotState({final  List<NexBotChatEntry> messages = const [], this.isThinking = false, this.workspaceId, this.currentPath, this.errorMessage}): _messages = messages;
  

 final  List<NexBotChatEntry> _messages;
@override@JsonKey() List<NexBotChatEntry> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}

@override@JsonKey() final  bool isThinking;
@override final  int? workspaceId;
@override final  String? currentPath;
@override final  String? errorMessage;

/// Create a copy of NexBotState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NexBotStateCopyWith<_NexBotState> get copyWith => __$NexBotStateCopyWithImpl<_NexBotState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NexBotState&&const DeepCollectionEquality().equals(other._messages, _messages)&&(identical(other.isThinking, isThinking) || other.isThinking == isThinking)&&(identical(other.workspaceId, workspaceId) || other.workspaceId == workspaceId)&&(identical(other.currentPath, currentPath) || other.currentPath == currentPath)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_messages),isThinking,workspaceId,currentPath,errorMessage);

@override
String toString() {
  return 'NexBotState(messages: $messages, isThinking: $isThinking, workspaceId: $workspaceId, currentPath: $currentPath, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$NexBotStateCopyWith<$Res> implements $NexBotStateCopyWith<$Res> {
  factory _$NexBotStateCopyWith(_NexBotState value, $Res Function(_NexBotState) _then) = __$NexBotStateCopyWithImpl;
@override @useResult
$Res call({
 List<NexBotChatEntry> messages, bool isThinking, int? workspaceId, String? currentPath, String? errorMessage
});




}
/// @nodoc
class __$NexBotStateCopyWithImpl<$Res>
    implements _$NexBotStateCopyWith<$Res> {
  __$NexBotStateCopyWithImpl(this._self, this._then);

  final _NexBotState _self;
  final $Res Function(_NexBotState) _then;

/// Create a copy of NexBotState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? messages = null,Object? isThinking = null,Object? workspaceId = freezed,Object? currentPath = freezed,Object? errorMessage = freezed,}) {
  return _then(_NexBotState(
messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<NexBotChatEntry>,isThinking: null == isThinking ? _self.isThinking : isThinking // ignore: cast_nullable_to_non_nullable
as bool,workspaceId: freezed == workspaceId ? _self.workspaceId : workspaceId // ignore: cast_nullable_to_non_nullable
as int?,currentPath: freezed == currentPath ? _self.currentPath : currentPath // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
