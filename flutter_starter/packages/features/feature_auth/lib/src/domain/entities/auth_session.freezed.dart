// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthUser {

 int get id; String get userName; String get email; String? get firstName; String? get lastName; String? get fullName; String? get phone; AuthUserGender? get gender; String? get birthDate; String? get avatar; AuthUserRole get role; AuthUserStatus get status; bool get verified; bool get twoFactorEnabled;
/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthUserCopyWith<AuthUser> get copyWith => _$AuthUserCopyWithImpl<AuthUser>(this as AuthUser, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthUser&&(identical(other.id, id) || other.id == id)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.email, email) || other.email == email)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.role, role) || other.role == role)&&(identical(other.status, status) || other.status == status)&&(identical(other.verified, verified) || other.verified == verified)&&(identical(other.twoFactorEnabled, twoFactorEnabled) || other.twoFactorEnabled == twoFactorEnabled));
}


@override
int get hashCode => Object.hash(runtimeType,id,userName,email,firstName,lastName,fullName,phone,gender,birthDate,avatar,role,status,verified,twoFactorEnabled);

@override
String toString() {
  return 'AuthUser(id: $id, userName: $userName, email: $email, firstName: $firstName, lastName: $lastName, fullName: $fullName, phone: $phone, gender: $gender, birthDate: $birthDate, avatar: $avatar, role: $role, status: $status, verified: $verified, twoFactorEnabled: $twoFactorEnabled)';
}


}

/// @nodoc
abstract mixin class $AuthUserCopyWith<$Res>  {
  factory $AuthUserCopyWith(AuthUser value, $Res Function(AuthUser) _then) = _$AuthUserCopyWithImpl;
@useResult
$Res call({
 int id, String userName, String email, String? firstName, String? lastName, String? fullName, String? phone, AuthUserGender? gender, String? birthDate, String? avatar, AuthUserRole role, AuthUserStatus status, bool verified, bool twoFactorEnabled
});




}
/// @nodoc
class _$AuthUserCopyWithImpl<$Res>
    implements $AuthUserCopyWith<$Res> {
  _$AuthUserCopyWithImpl(this._self, this._then);

  final AuthUser _self;
  final $Res Function(AuthUser) _then;

/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userName = null,Object? email = null,Object? firstName = freezed,Object? lastName = freezed,Object? fullName = freezed,Object? phone = freezed,Object? gender = freezed,Object? birthDate = freezed,Object? avatar = freezed,Object? role = null,Object? status = null,Object? verified = null,Object? twoFactorEnabled = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as AuthUserGender?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as AuthUserRole,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AuthUserStatus,verified: null == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool,twoFactorEnabled: null == twoFactorEnabled ? _self.twoFactorEnabled : twoFactorEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthUser].
extension AuthUserPatterns on AuthUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthUser value)  $default,){
final _that = this;
switch (_that) {
case _AuthUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthUser value)?  $default,){
final _that = this;
switch (_that) {
case _AuthUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String userName,  String email,  String? firstName,  String? lastName,  String? fullName,  String? phone,  AuthUserGender? gender,  String? birthDate,  String? avatar,  AuthUserRole role,  AuthUserStatus status,  bool verified,  bool twoFactorEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthUser() when $default != null:
return $default(_that.id,_that.userName,_that.email,_that.firstName,_that.lastName,_that.fullName,_that.phone,_that.gender,_that.birthDate,_that.avatar,_that.role,_that.status,_that.verified,_that.twoFactorEnabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String userName,  String email,  String? firstName,  String? lastName,  String? fullName,  String? phone,  AuthUserGender? gender,  String? birthDate,  String? avatar,  AuthUserRole role,  AuthUserStatus status,  bool verified,  bool twoFactorEnabled)  $default,) {final _that = this;
switch (_that) {
case _AuthUser():
return $default(_that.id,_that.userName,_that.email,_that.firstName,_that.lastName,_that.fullName,_that.phone,_that.gender,_that.birthDate,_that.avatar,_that.role,_that.status,_that.verified,_that.twoFactorEnabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String userName,  String email,  String? firstName,  String? lastName,  String? fullName,  String? phone,  AuthUserGender? gender,  String? birthDate,  String? avatar,  AuthUserRole role,  AuthUserStatus status,  bool verified,  bool twoFactorEnabled)?  $default,) {final _that = this;
switch (_that) {
case _AuthUser() when $default != null:
return $default(_that.id,_that.userName,_that.email,_that.firstName,_that.lastName,_that.fullName,_that.phone,_that.gender,_that.birthDate,_that.avatar,_that.role,_that.status,_that.verified,_that.twoFactorEnabled);case _:
  return null;

}
}

}

/// @nodoc


class _AuthUser implements AuthUser {
  const _AuthUser({required this.id, required this.userName, required this.email, this.firstName, this.lastName, this.fullName, this.phone, this.gender, this.birthDate, this.avatar, required this.role, required this.status, required this.verified, this.twoFactorEnabled = false});
  

@override final  int id;
@override final  String userName;
@override final  String email;
@override final  String? firstName;
@override final  String? lastName;
@override final  String? fullName;
@override final  String? phone;
@override final  AuthUserGender? gender;
@override final  String? birthDate;
@override final  String? avatar;
@override final  AuthUserRole role;
@override final  AuthUserStatus status;
@override final  bool verified;
@override@JsonKey() final  bool twoFactorEnabled;

/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthUserCopyWith<_AuthUser> get copyWith => __$AuthUserCopyWithImpl<_AuthUser>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthUser&&(identical(other.id, id) || other.id == id)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.email, email) || other.email == email)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.role, role) || other.role == role)&&(identical(other.status, status) || other.status == status)&&(identical(other.verified, verified) || other.verified == verified)&&(identical(other.twoFactorEnabled, twoFactorEnabled) || other.twoFactorEnabled == twoFactorEnabled));
}


@override
int get hashCode => Object.hash(runtimeType,id,userName,email,firstName,lastName,fullName,phone,gender,birthDate,avatar,role,status,verified,twoFactorEnabled);

@override
String toString() {
  return 'AuthUser(id: $id, userName: $userName, email: $email, firstName: $firstName, lastName: $lastName, fullName: $fullName, phone: $phone, gender: $gender, birthDate: $birthDate, avatar: $avatar, role: $role, status: $status, verified: $verified, twoFactorEnabled: $twoFactorEnabled)';
}


}

/// @nodoc
abstract mixin class _$AuthUserCopyWith<$Res> implements $AuthUserCopyWith<$Res> {
  factory _$AuthUserCopyWith(_AuthUser value, $Res Function(_AuthUser) _then) = __$AuthUserCopyWithImpl;
@override @useResult
$Res call({
 int id, String userName, String email, String? firstName, String? lastName, String? fullName, String? phone, AuthUserGender? gender, String? birthDate, String? avatar, AuthUserRole role, AuthUserStatus status, bool verified, bool twoFactorEnabled
});




}
/// @nodoc
class __$AuthUserCopyWithImpl<$Res>
    implements _$AuthUserCopyWith<$Res> {
  __$AuthUserCopyWithImpl(this._self, this._then);

  final _AuthUser _self;
  final $Res Function(_AuthUser) _then;

/// Create a copy of AuthUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userName = null,Object? email = null,Object? firstName = freezed,Object? lastName = freezed,Object? fullName = freezed,Object? phone = freezed,Object? gender = freezed,Object? birthDate = freezed,Object? avatar = freezed,Object? role = null,Object? status = null,Object? verified = null,Object? twoFactorEnabled = null,}) {
  return _then(_AuthUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as AuthUserGender?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as AuthUserRole,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AuthUserStatus,verified: null == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool,twoFactorEnabled: null == twoFactorEnabled ? _self.twoFactorEnabled : twoFactorEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$AuthSession {

 String get accessToken; AuthUser get user; DateTime? get expiresAt;
/// Create a copy of AuthSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthSessionCopyWith<AuthSession> get copyWith => _$AuthSessionCopyWithImpl<AuthSession>(this as AuthSession, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthSession&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.user, user) || other.user == user)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}


@override
int get hashCode => Object.hash(runtimeType,accessToken,user,expiresAt);

@override
String toString() {
  return 'AuthSession(accessToken: $accessToken, user: $user, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class $AuthSessionCopyWith<$Res>  {
  factory $AuthSessionCopyWith(AuthSession value, $Res Function(AuthSession) _then) = _$AuthSessionCopyWithImpl;
@useResult
$Res call({
 String accessToken, AuthUser user, DateTime? expiresAt
});


$AuthUserCopyWith<$Res> get user;

}
/// @nodoc
class _$AuthSessionCopyWithImpl<$Res>
    implements $AuthSessionCopyWith<$Res> {
  _$AuthSessionCopyWithImpl(this._self, this._then);

  final AuthSession _self;
  final $Res Function(AuthSession) _then;

/// Create a copy of AuthSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accessToken = null,Object? user = null,Object? expiresAt = freezed,}) {
  return _then(_self.copyWith(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AuthUser,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of AuthSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthUserCopyWith<$Res> get user {
  
  return $AuthUserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [AuthSession].
extension AuthSessionPatterns on AuthSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthSession value)  $default,){
final _that = this;
switch (_that) {
case _AuthSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthSession value)?  $default,){
final _that = this;
switch (_that) {
case _AuthSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String accessToken,  AuthUser user,  DateTime? expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthSession() when $default != null:
return $default(_that.accessToken,_that.user,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String accessToken,  AuthUser user,  DateTime? expiresAt)  $default,) {final _that = this;
switch (_that) {
case _AuthSession():
return $default(_that.accessToken,_that.user,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String accessToken,  AuthUser user,  DateTime? expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _AuthSession() when $default != null:
return $default(_that.accessToken,_that.user,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc


class _AuthSession implements AuthSession {
  const _AuthSession({required this.accessToken, required this.user, this.expiresAt});
  

@override final  String accessToken;
@override final  AuthUser user;
@override final  DateTime? expiresAt;

/// Create a copy of AuthSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthSessionCopyWith<_AuthSession> get copyWith => __$AuthSessionCopyWithImpl<_AuthSession>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthSession&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.user, user) || other.user == user)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}


@override
int get hashCode => Object.hash(runtimeType,accessToken,user,expiresAt);

@override
String toString() {
  return 'AuthSession(accessToken: $accessToken, user: $user, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$AuthSessionCopyWith<$Res> implements $AuthSessionCopyWith<$Res> {
  factory _$AuthSessionCopyWith(_AuthSession value, $Res Function(_AuthSession) _then) = __$AuthSessionCopyWithImpl;
@override @useResult
$Res call({
 String accessToken, AuthUser user, DateTime? expiresAt
});


@override $AuthUserCopyWith<$Res> get user;

}
/// @nodoc
class __$AuthSessionCopyWithImpl<$Res>
    implements _$AuthSessionCopyWith<$Res> {
  __$AuthSessionCopyWithImpl(this._self, this._then);

  final _AuthSession _self;
  final $Res Function(_AuthSession) _then;

/// Create a copy of AuthSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accessToken = null,Object? user = null,Object? expiresAt = freezed,}) {
  return _then(_AuthSession(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AuthUser,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of AuthSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthUserCopyWith<$Res> get user {
  
  return $AuthUserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

/// @nodoc
mixin _$GoogleAuthOutcome {

 bool get requiresVerification; String get email; String get message; AuthSession? get session;
/// Create a copy of GoogleAuthOutcome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoogleAuthOutcomeCopyWith<GoogleAuthOutcome> get copyWith => _$GoogleAuthOutcomeCopyWithImpl<GoogleAuthOutcome>(this as GoogleAuthOutcome, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoogleAuthOutcome&&(identical(other.requiresVerification, requiresVerification) || other.requiresVerification == requiresVerification)&&(identical(other.email, email) || other.email == email)&&(identical(other.message, message) || other.message == message)&&(identical(other.session, session) || other.session == session));
}


@override
int get hashCode => Object.hash(runtimeType,requiresVerification,email,message,session);

@override
String toString() {
  return 'GoogleAuthOutcome(requiresVerification: $requiresVerification, email: $email, message: $message, session: $session)';
}


}

/// @nodoc
abstract mixin class $GoogleAuthOutcomeCopyWith<$Res>  {
  factory $GoogleAuthOutcomeCopyWith(GoogleAuthOutcome value, $Res Function(GoogleAuthOutcome) _then) = _$GoogleAuthOutcomeCopyWithImpl;
@useResult
$Res call({
 bool requiresVerification, String email, String message, AuthSession? session
});


$AuthSessionCopyWith<$Res>? get session;

}
/// @nodoc
class _$GoogleAuthOutcomeCopyWithImpl<$Res>
    implements $GoogleAuthOutcomeCopyWith<$Res> {
  _$GoogleAuthOutcomeCopyWithImpl(this._self, this._then);

  final GoogleAuthOutcome _self;
  final $Res Function(GoogleAuthOutcome) _then;

/// Create a copy of GoogleAuthOutcome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requiresVerification = null,Object? email = null,Object? message = null,Object? session = freezed,}) {
  return _then(_self.copyWith(
requiresVerification: null == requiresVerification ? _self.requiresVerification : requiresVerification // ignore: cast_nullable_to_non_nullable
as bool,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,session: freezed == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as AuthSession?,
  ));
}
/// Create a copy of GoogleAuthOutcome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthSessionCopyWith<$Res>? get session {
    if (_self.session == null) {
    return null;
  }

  return $AuthSessionCopyWith<$Res>(_self.session!, (value) {
    return _then(_self.copyWith(session: value));
  });
}
}


/// Adds pattern-matching-related methods to [GoogleAuthOutcome].
extension GoogleAuthOutcomePatterns on GoogleAuthOutcome {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GoogleAuthOutcome value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GoogleAuthOutcome() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GoogleAuthOutcome value)  $default,){
final _that = this;
switch (_that) {
case _GoogleAuthOutcome():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GoogleAuthOutcome value)?  $default,){
final _that = this;
switch (_that) {
case _GoogleAuthOutcome() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool requiresVerification,  String email,  String message,  AuthSession? session)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GoogleAuthOutcome() when $default != null:
return $default(_that.requiresVerification,_that.email,_that.message,_that.session);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool requiresVerification,  String email,  String message,  AuthSession? session)  $default,) {final _that = this;
switch (_that) {
case _GoogleAuthOutcome():
return $default(_that.requiresVerification,_that.email,_that.message,_that.session);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool requiresVerification,  String email,  String message,  AuthSession? session)?  $default,) {final _that = this;
switch (_that) {
case _GoogleAuthOutcome() when $default != null:
return $default(_that.requiresVerification,_that.email,_that.message,_that.session);case _:
  return null;

}
}

}

/// @nodoc


class _GoogleAuthOutcome implements GoogleAuthOutcome {
  const _GoogleAuthOutcome({required this.requiresVerification, required this.email, required this.message, this.session});
  

@override final  bool requiresVerification;
@override final  String email;
@override final  String message;
@override final  AuthSession? session;

/// Create a copy of GoogleAuthOutcome
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoogleAuthOutcomeCopyWith<_GoogleAuthOutcome> get copyWith => __$GoogleAuthOutcomeCopyWithImpl<_GoogleAuthOutcome>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GoogleAuthOutcome&&(identical(other.requiresVerification, requiresVerification) || other.requiresVerification == requiresVerification)&&(identical(other.email, email) || other.email == email)&&(identical(other.message, message) || other.message == message)&&(identical(other.session, session) || other.session == session));
}


@override
int get hashCode => Object.hash(runtimeType,requiresVerification,email,message,session);

@override
String toString() {
  return 'GoogleAuthOutcome(requiresVerification: $requiresVerification, email: $email, message: $message, session: $session)';
}


}

/// @nodoc
abstract mixin class _$GoogleAuthOutcomeCopyWith<$Res> implements $GoogleAuthOutcomeCopyWith<$Res> {
  factory _$GoogleAuthOutcomeCopyWith(_GoogleAuthOutcome value, $Res Function(_GoogleAuthOutcome) _then) = __$GoogleAuthOutcomeCopyWithImpl;
@override @useResult
$Res call({
 bool requiresVerification, String email, String message, AuthSession? session
});


@override $AuthSessionCopyWith<$Res>? get session;

}
/// @nodoc
class __$GoogleAuthOutcomeCopyWithImpl<$Res>
    implements _$GoogleAuthOutcomeCopyWith<$Res> {
  __$GoogleAuthOutcomeCopyWithImpl(this._self, this._then);

  final _GoogleAuthOutcome _self;
  final $Res Function(_GoogleAuthOutcome) _then;

/// Create a copy of GoogleAuthOutcome
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requiresVerification = null,Object? email = null,Object? message = null,Object? session = freezed,}) {
  return _then(_GoogleAuthOutcome(
requiresVerification: null == requiresVerification ? _self.requiresVerification : requiresVerification // ignore: cast_nullable_to_non_nullable
as bool,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,session: freezed == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as AuthSession?,
  ));
}

/// Create a copy of GoogleAuthOutcome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthSessionCopyWith<$Res>? get session {
    if (_self.session == null) {
    return null;
  }

  return $AuthSessionCopyWith<$Res>(_self.session!, (value) {
    return _then(_self.copyWith(session: value));
  });
}
}

/// @nodoc
mixin _$ResetTokenStatus {

 bool get valid; String get message; String? get email;
/// Create a copy of ResetTokenStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResetTokenStatusCopyWith<ResetTokenStatus> get copyWith => _$ResetTokenStatusCopyWithImpl<ResetTokenStatus>(this as ResetTokenStatus, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetTokenStatus&&(identical(other.valid, valid) || other.valid == valid)&&(identical(other.message, message) || other.message == message)&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode => Object.hash(runtimeType,valid,message,email);

@override
String toString() {
  return 'ResetTokenStatus(valid: $valid, message: $message, email: $email)';
}


}

/// @nodoc
abstract mixin class $ResetTokenStatusCopyWith<$Res>  {
  factory $ResetTokenStatusCopyWith(ResetTokenStatus value, $Res Function(ResetTokenStatus) _then) = _$ResetTokenStatusCopyWithImpl;
@useResult
$Res call({
 bool valid, String message, String? email
});




}
/// @nodoc
class _$ResetTokenStatusCopyWithImpl<$Res>
    implements $ResetTokenStatusCopyWith<$Res> {
  _$ResetTokenStatusCopyWithImpl(this._self, this._then);

  final ResetTokenStatus _self;
  final $Res Function(ResetTokenStatus) _then;

/// Create a copy of ResetTokenStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? valid = null,Object? message = null,Object? email = freezed,}) {
  return _then(_self.copyWith(
valid: null == valid ? _self.valid : valid // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ResetTokenStatus].
extension ResetTokenStatusPatterns on ResetTokenStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResetTokenStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResetTokenStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResetTokenStatus value)  $default,){
final _that = this;
switch (_that) {
case _ResetTokenStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResetTokenStatus value)?  $default,){
final _that = this;
switch (_that) {
case _ResetTokenStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool valid,  String message,  String? email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResetTokenStatus() when $default != null:
return $default(_that.valid,_that.message,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool valid,  String message,  String? email)  $default,) {final _that = this;
switch (_that) {
case _ResetTokenStatus():
return $default(_that.valid,_that.message,_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool valid,  String message,  String? email)?  $default,) {final _that = this;
switch (_that) {
case _ResetTokenStatus() when $default != null:
return $default(_that.valid,_that.message,_that.email);case _:
  return null;

}
}

}

/// @nodoc


class _ResetTokenStatus implements ResetTokenStatus {
  const _ResetTokenStatus({required this.valid, required this.message, this.email});
  

@override final  bool valid;
@override final  String message;
@override final  String? email;

/// Create a copy of ResetTokenStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResetTokenStatusCopyWith<_ResetTokenStatus> get copyWith => __$ResetTokenStatusCopyWithImpl<_ResetTokenStatus>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetTokenStatus&&(identical(other.valid, valid) || other.valid == valid)&&(identical(other.message, message) || other.message == message)&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode => Object.hash(runtimeType,valid,message,email);

@override
String toString() {
  return 'ResetTokenStatus(valid: $valid, message: $message, email: $email)';
}


}

/// @nodoc
abstract mixin class _$ResetTokenStatusCopyWith<$Res> implements $ResetTokenStatusCopyWith<$Res> {
  factory _$ResetTokenStatusCopyWith(_ResetTokenStatus value, $Res Function(_ResetTokenStatus) _then) = __$ResetTokenStatusCopyWithImpl;
@override @useResult
$Res call({
 bool valid, String message, String? email
});




}
/// @nodoc
class __$ResetTokenStatusCopyWithImpl<$Res>
    implements _$ResetTokenStatusCopyWith<$Res> {
  __$ResetTokenStatusCopyWithImpl(this._self, this._then);

  final _ResetTokenStatus _self;
  final $Res Function(_ResetTokenStatus) _then;

/// Create a copy of ResetTokenStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? valid = null,Object? message = null,Object? email = freezed,}) {
  return _then(_ResetTokenStatus(
valid: null == valid ? _self.valid : valid // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
