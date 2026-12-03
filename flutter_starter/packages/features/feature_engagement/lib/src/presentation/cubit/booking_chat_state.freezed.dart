// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_chat_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookingChatState {

 BookingConversation? get conversation; List<BookingChatMessage> get messages; List<String> get smartReplies; bool get isLoading; bool get isSending; bool get isLoadingAi; bool get isSocketConnected; String? get adjustedDraft; String? get infoMessage; String? get errorMessage;
/// Create a copy of BookingChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingChatStateCopyWith<BookingChatState> get copyWith => _$BookingChatStateCopyWithImpl<BookingChatState>(this as BookingChatState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingChatState&&(identical(other.conversation, conversation) || other.conversation == conversation)&&const DeepCollectionEquality().equals(other.messages, messages)&&const DeepCollectionEquality().equals(other.smartReplies, smartReplies)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSending, isSending) || other.isSending == isSending)&&(identical(other.isLoadingAi, isLoadingAi) || other.isLoadingAi == isLoadingAi)&&(identical(other.isSocketConnected, isSocketConnected) || other.isSocketConnected == isSocketConnected)&&(identical(other.adjustedDraft, adjustedDraft) || other.adjustedDraft == adjustedDraft)&&(identical(other.infoMessage, infoMessage) || other.infoMessage == infoMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,conversation,const DeepCollectionEquality().hash(messages),const DeepCollectionEquality().hash(smartReplies),isLoading,isSending,isLoadingAi,isSocketConnected,adjustedDraft,infoMessage,errorMessage);

@override
String toString() {
  return 'BookingChatState(conversation: $conversation, messages: $messages, smartReplies: $smartReplies, isLoading: $isLoading, isSending: $isSending, isLoadingAi: $isLoadingAi, isSocketConnected: $isSocketConnected, adjustedDraft: $adjustedDraft, infoMessage: $infoMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $BookingChatStateCopyWith<$Res>  {
  factory $BookingChatStateCopyWith(BookingChatState value, $Res Function(BookingChatState) _then) = _$BookingChatStateCopyWithImpl;
@useResult
$Res call({
 BookingConversation? conversation, List<BookingChatMessage> messages, List<String> smartReplies, bool isLoading, bool isSending, bool isLoadingAi, bool isSocketConnected, String? adjustedDraft, String? infoMessage, String? errorMessage
});




}
/// @nodoc
class _$BookingChatStateCopyWithImpl<$Res>
    implements $BookingChatStateCopyWith<$Res> {
  _$BookingChatStateCopyWithImpl(this._self, this._then);

  final BookingChatState _self;
  final $Res Function(BookingChatState) _then;

/// Create a copy of BookingChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? conversation = freezed,Object? messages = null,Object? smartReplies = null,Object? isLoading = null,Object? isSending = null,Object? isLoadingAi = null,Object? isSocketConnected = null,Object? adjustedDraft = freezed,Object? infoMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
conversation: freezed == conversation ? _self.conversation : conversation // ignore: cast_nullable_to_non_nullable
as BookingConversation?,messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<BookingChatMessage>,smartReplies: null == smartReplies ? _self.smartReplies : smartReplies // ignore: cast_nullable_to_non_nullable
as List<String>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSending: null == isSending ? _self.isSending : isSending // ignore: cast_nullable_to_non_nullable
as bool,isLoadingAi: null == isLoadingAi ? _self.isLoadingAi : isLoadingAi // ignore: cast_nullable_to_non_nullable
as bool,isSocketConnected: null == isSocketConnected ? _self.isSocketConnected : isSocketConnected // ignore: cast_nullable_to_non_nullable
as bool,adjustedDraft: freezed == adjustedDraft ? _self.adjustedDraft : adjustedDraft // ignore: cast_nullable_to_non_nullable
as String?,infoMessage: freezed == infoMessage ? _self.infoMessage : infoMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingChatState].
extension BookingChatStatePatterns on BookingChatState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingChatState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingChatState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingChatState value)  $default,){
final _that = this;
switch (_that) {
case _BookingChatState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingChatState value)?  $default,){
final _that = this;
switch (_that) {
case _BookingChatState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BookingConversation? conversation,  List<BookingChatMessage> messages,  List<String> smartReplies,  bool isLoading,  bool isSending,  bool isLoadingAi,  bool isSocketConnected,  String? adjustedDraft,  String? infoMessage,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingChatState() when $default != null:
return $default(_that.conversation,_that.messages,_that.smartReplies,_that.isLoading,_that.isSending,_that.isLoadingAi,_that.isSocketConnected,_that.adjustedDraft,_that.infoMessage,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BookingConversation? conversation,  List<BookingChatMessage> messages,  List<String> smartReplies,  bool isLoading,  bool isSending,  bool isLoadingAi,  bool isSocketConnected,  String? adjustedDraft,  String? infoMessage,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _BookingChatState():
return $default(_that.conversation,_that.messages,_that.smartReplies,_that.isLoading,_that.isSending,_that.isLoadingAi,_that.isSocketConnected,_that.adjustedDraft,_that.infoMessage,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BookingConversation? conversation,  List<BookingChatMessage> messages,  List<String> smartReplies,  bool isLoading,  bool isSending,  bool isLoadingAi,  bool isSocketConnected,  String? adjustedDraft,  String? infoMessage,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _BookingChatState() when $default != null:
return $default(_that.conversation,_that.messages,_that.smartReplies,_that.isLoading,_that.isSending,_that.isLoadingAi,_that.isSocketConnected,_that.adjustedDraft,_that.infoMessage,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _BookingChatState implements BookingChatState {
  const _BookingChatState({this.conversation, final  List<BookingChatMessage> messages = const [], final  List<String> smartReplies = const [], this.isLoading = true, this.isSending = false, this.isLoadingAi = false, this.isSocketConnected = false, this.adjustedDraft, this.infoMessage, this.errorMessage}): _messages = messages,_smartReplies = smartReplies;
  

@override final  BookingConversation? conversation;
 final  List<BookingChatMessage> _messages;
@override@JsonKey() List<BookingChatMessage> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}

 final  List<String> _smartReplies;
@override@JsonKey() List<String> get smartReplies {
  if (_smartReplies is EqualUnmodifiableListView) return _smartReplies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_smartReplies);
}

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isSending;
@override@JsonKey() final  bool isLoadingAi;
@override@JsonKey() final  bool isSocketConnected;
@override final  String? adjustedDraft;
@override final  String? infoMessage;
@override final  String? errorMessage;

/// Create a copy of BookingChatState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingChatStateCopyWith<_BookingChatState> get copyWith => __$BookingChatStateCopyWithImpl<_BookingChatState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingChatState&&(identical(other.conversation, conversation) || other.conversation == conversation)&&const DeepCollectionEquality().equals(other._messages, _messages)&&const DeepCollectionEquality().equals(other._smartReplies, _smartReplies)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSending, isSending) || other.isSending == isSending)&&(identical(other.isLoadingAi, isLoadingAi) || other.isLoadingAi == isLoadingAi)&&(identical(other.isSocketConnected, isSocketConnected) || other.isSocketConnected == isSocketConnected)&&(identical(other.adjustedDraft, adjustedDraft) || other.adjustedDraft == adjustedDraft)&&(identical(other.infoMessage, infoMessage) || other.infoMessage == infoMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,conversation,const DeepCollectionEquality().hash(_messages),const DeepCollectionEquality().hash(_smartReplies),isLoading,isSending,isLoadingAi,isSocketConnected,adjustedDraft,infoMessage,errorMessage);

@override
String toString() {
  return 'BookingChatState(conversation: $conversation, messages: $messages, smartReplies: $smartReplies, isLoading: $isLoading, isSending: $isSending, isLoadingAi: $isLoadingAi, isSocketConnected: $isSocketConnected, adjustedDraft: $adjustedDraft, infoMessage: $infoMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$BookingChatStateCopyWith<$Res> implements $BookingChatStateCopyWith<$Res> {
  factory _$BookingChatStateCopyWith(_BookingChatState value, $Res Function(_BookingChatState) _then) = __$BookingChatStateCopyWithImpl;
@override @useResult
$Res call({
 BookingConversation? conversation, List<BookingChatMessage> messages, List<String> smartReplies, bool isLoading, bool isSending, bool isLoadingAi, bool isSocketConnected, String? adjustedDraft, String? infoMessage, String? errorMessage
});




}
/// @nodoc
class __$BookingChatStateCopyWithImpl<$Res>
    implements _$BookingChatStateCopyWith<$Res> {
  __$BookingChatStateCopyWithImpl(this._self, this._then);

  final _BookingChatState _self;
  final $Res Function(_BookingChatState) _then;

/// Create a copy of BookingChatState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? conversation = freezed,Object? messages = null,Object? smartReplies = null,Object? isLoading = null,Object? isSending = null,Object? isLoadingAi = null,Object? isSocketConnected = null,Object? adjustedDraft = freezed,Object? infoMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_BookingChatState(
conversation: freezed == conversation ? _self.conversation : conversation // ignore: cast_nullable_to_non_nullable
as BookingConversation?,messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<BookingChatMessage>,smartReplies: null == smartReplies ? _self._smartReplies : smartReplies // ignore: cast_nullable_to_non_nullable
as List<String>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSending: null == isSending ? _self.isSending : isSending // ignore: cast_nullable_to_non_nullable
as bool,isLoadingAi: null == isLoadingAi ? _self.isLoadingAi : isLoadingAi // ignore: cast_nullable_to_non_nullable
as bool,isSocketConnected: null == isSocketConnected ? _self.isSocketConnected : isSocketConnected // ignore: cast_nullable_to_non_nullable
as bool,adjustedDraft: freezed == adjustedDraft ? _self.adjustedDraft : adjustedDraft // ignore: cast_nullable_to_non_nullable
as String?,infoMessage: freezed == infoMessage ? _self.infoMessage : infoMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
