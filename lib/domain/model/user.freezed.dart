// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$User {

 String get id; String get idpId; String get name; String get email; Language get language; String get roleId; String get roleName; List<String> get roles; bool get authLoginAs; String? get locale; String? get defaultService;
/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserCopyWith<User> get copyWith => _$UserCopyWithImpl<User>(this as User, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is User&&(identical(other.id, id) || other.id == id)&&(identical(other.idpId, idpId) || other.idpId == idpId)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.language, language) || other.language == language)&&(identical(other.roleId, roleId) || other.roleId == roleId)&&(identical(other.roleName, roleName) || other.roleName == roleName)&&const DeepCollectionEquality().equals(other.roles, roles)&&(identical(other.authLoginAs, authLoginAs) || other.authLoginAs == authLoginAs)&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.defaultService, defaultService) || other.defaultService == defaultService));
}


@override
int get hashCode => Object.hash(runtimeType,id,idpId,name,email,language,roleId,roleName,const DeepCollectionEquality().hash(roles),authLoginAs,locale,defaultService);

@override
String toString() {
  return 'User(id: $id, idpId: $idpId, name: $name, email: $email, language: $language, roleId: $roleId, roleName: $roleName, roles: $roles, authLoginAs: $authLoginAs, locale: $locale, defaultService: $defaultService)';
}


}

/// @nodoc
abstract mixin class $UserCopyWith<$Res>  {
  factory $UserCopyWith(User value, $Res Function(User) _then) = _$UserCopyWithImpl;
@useResult
$Res call({
 String id, String idpId, String name, String email, Language language, String roleId, String roleName, List<String> roles, bool authLoginAs, String? locale, String? defaultService
});




}
/// @nodoc
class _$UserCopyWithImpl<$Res>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._self, this._then);

  final User _self;
  final $Res Function(User) _then;

/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? idpId = null,Object? name = null,Object? email = null,Object? language = null,Object? roleId = null,Object? roleName = null,Object? roles = null,Object? authLoginAs = null,Object? locale = freezed,Object? defaultService = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,idpId: null == idpId ? _self.idpId : idpId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as Language,roleId: null == roleId ? _self.roleId : roleId // ignore: cast_nullable_to_non_nullable
as String,roleName: null == roleName ? _self.roleName : roleName // ignore: cast_nullable_to_non_nullable
as String,roles: null == roles ? _self.roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>,authLoginAs: null == authLoginAs ? _self.authLoginAs : authLoginAs // ignore: cast_nullable_to_non_nullable
as bool,locale: freezed == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as String?,defaultService: freezed == defaultService ? _self.defaultService : defaultService // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [User].
extension UserPatterns on User {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _User value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _User() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _User value)  $default,){
final _that = this;
switch (_that) {
case _User():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _User value)?  $default,){
final _that = this;
switch (_that) {
case _User() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String idpId,  String name,  String email,  Language language,  String roleId,  String roleName,  List<String> roles,  bool authLoginAs,  String? locale,  String? defaultService)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _User() when $default != null:
return $default(_that.id,_that.idpId,_that.name,_that.email,_that.language,_that.roleId,_that.roleName,_that.roles,_that.authLoginAs,_that.locale,_that.defaultService);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String idpId,  String name,  String email,  Language language,  String roleId,  String roleName,  List<String> roles,  bool authLoginAs,  String? locale,  String? defaultService)  $default,) {final _that = this;
switch (_that) {
case _User():
return $default(_that.id,_that.idpId,_that.name,_that.email,_that.language,_that.roleId,_that.roleName,_that.roles,_that.authLoginAs,_that.locale,_that.defaultService);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String idpId,  String name,  String email,  Language language,  String roleId,  String roleName,  List<String> roles,  bool authLoginAs,  String? locale,  String? defaultService)?  $default,) {final _that = this;
switch (_that) {
case _User() when $default != null:
return $default(_that.id,_that.idpId,_that.name,_that.email,_that.language,_that.roleId,_that.roleName,_that.roles,_that.authLoginAs,_that.locale,_that.defaultService);case _:
  return null;

}
}

}

/// @nodoc


class _User implements User {
  const _User({required this.id, required this.idpId, required this.name, required this.email, required this.language, required this.roleId, required this.roleName, required final  List<String> roles, required this.authLoginAs, this.locale, this.defaultService}): _roles = roles;
  

@override final  String id;
@override final  String idpId;
@override final  String name;
@override final  String email;
@override final  Language language;
@override final  String roleId;
@override final  String roleName;
 final  List<String> _roles;
@override List<String> get roles {
  if (_roles is EqualUnmodifiableListView) return _roles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_roles);
}

@override final  bool authLoginAs;
@override final  String? locale;
@override final  String? defaultService;

/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserCopyWith<_User> get copyWith => __$UserCopyWithImpl<_User>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _User&&(identical(other.id, id) || other.id == id)&&(identical(other.idpId, idpId) || other.idpId == idpId)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.language, language) || other.language == language)&&(identical(other.roleId, roleId) || other.roleId == roleId)&&(identical(other.roleName, roleName) || other.roleName == roleName)&&const DeepCollectionEquality().equals(other._roles, _roles)&&(identical(other.authLoginAs, authLoginAs) || other.authLoginAs == authLoginAs)&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.defaultService, defaultService) || other.defaultService == defaultService));
}


@override
int get hashCode => Object.hash(runtimeType,id,idpId,name,email,language,roleId,roleName,const DeepCollectionEquality().hash(_roles),authLoginAs,locale,defaultService);

@override
String toString() {
  return 'User(id: $id, idpId: $idpId, name: $name, email: $email, language: $language, roleId: $roleId, roleName: $roleName, roles: $roles, authLoginAs: $authLoginAs, locale: $locale, defaultService: $defaultService)';
}


}

/// @nodoc
abstract mixin class _$UserCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$UserCopyWith(_User value, $Res Function(_User) _then) = __$UserCopyWithImpl;
@override @useResult
$Res call({
 String id, String idpId, String name, String email, Language language, String roleId, String roleName, List<String> roles, bool authLoginAs, String? locale, String? defaultService
});




}
/// @nodoc
class __$UserCopyWithImpl<$Res>
    implements _$UserCopyWith<$Res> {
  __$UserCopyWithImpl(this._self, this._then);

  final _User _self;
  final $Res Function(_User) _then;

/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? idpId = null,Object? name = null,Object? email = null,Object? language = null,Object? roleId = null,Object? roleName = null,Object? roles = null,Object? authLoginAs = null,Object? locale = freezed,Object? defaultService = freezed,}) {
  return _then(_User(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,idpId: null == idpId ? _self.idpId : idpId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as Language,roleId: null == roleId ? _self.roleId : roleId // ignore: cast_nullable_to_non_nullable
as String,roleName: null == roleName ? _self.roleName : roleName // ignore: cast_nullable_to_non_nullable
as String,roles: null == roles ? _self._roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>,authLoginAs: null == authLoginAs ? _self.authLoginAs : authLoginAs // ignore: cast_nullable_to_non_nullable
as bool,locale: freezed == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as String?,defaultService: freezed == defaultService ? _self.defaultService : defaultService // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
