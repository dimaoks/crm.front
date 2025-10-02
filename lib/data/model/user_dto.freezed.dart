// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserDto {

 String get id;@JsonKey(name: 'idp_id') String get idpId; String get name; String get email; String get language; String? get locale;@JsonKey(name: 'role_id') String get roleId;@JsonKey(name: 'role_name') String get roleName; List<String> get roles;@JsonKey(name: 'default_service') String? get defaultService;@JsonKey(name: 'auth_login_as') bool get authLoginAs;
/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserDtoCopyWith<UserDto> get copyWith => _$UserDtoCopyWithImpl<UserDto>(this as UserDto, _$identity);

  /// Serializes this UserDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserDto&&(identical(other.id, id) || other.id == id)&&(identical(other.idpId, idpId) || other.idpId == idpId)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.language, language) || other.language == language)&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.roleId, roleId) || other.roleId == roleId)&&(identical(other.roleName, roleName) || other.roleName == roleName)&&const DeepCollectionEquality().equals(other.roles, roles)&&(identical(other.defaultService, defaultService) || other.defaultService == defaultService)&&(identical(other.authLoginAs, authLoginAs) || other.authLoginAs == authLoginAs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,idpId,name,email,language,locale,roleId,roleName,const DeepCollectionEquality().hash(roles),defaultService,authLoginAs);

@override
String toString() {
  return 'UserDto(id: $id, idpId: $idpId, name: $name, email: $email, language: $language, locale: $locale, roleId: $roleId, roleName: $roleName, roles: $roles, defaultService: $defaultService, authLoginAs: $authLoginAs)';
}


}

/// @nodoc
abstract mixin class $UserDtoCopyWith<$Res>  {
  factory $UserDtoCopyWith(UserDto value, $Res Function(UserDto) _then) = _$UserDtoCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'idp_id') String idpId, String name, String email, String language, String? locale,@JsonKey(name: 'role_id') String roleId,@JsonKey(name: 'role_name') String roleName, List<String> roles,@JsonKey(name: 'default_service') String? defaultService,@JsonKey(name: 'auth_login_as') bool authLoginAs
});




}
/// @nodoc
class _$UserDtoCopyWithImpl<$Res>
    implements $UserDtoCopyWith<$Res> {
  _$UserDtoCopyWithImpl(this._self, this._then);

  final UserDto _self;
  final $Res Function(UserDto) _then;

/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? idpId = null,Object? name = null,Object? email = null,Object? language = null,Object? locale = freezed,Object? roleId = null,Object? roleName = null,Object? roles = null,Object? defaultService = freezed,Object? authLoginAs = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,idpId: null == idpId ? _self.idpId : idpId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,locale: freezed == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as String?,roleId: null == roleId ? _self.roleId : roleId // ignore: cast_nullable_to_non_nullable
as String,roleName: null == roleName ? _self.roleName : roleName // ignore: cast_nullable_to_non_nullable
as String,roles: null == roles ? _self.roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>,defaultService: freezed == defaultService ? _self.defaultService : defaultService // ignore: cast_nullable_to_non_nullable
as String?,authLoginAs: null == authLoginAs ? _self.authLoginAs : authLoginAs // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [UserDto].
extension UserDtoPatterns on UserDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserDto value)  $default,){
final _that = this;
switch (_that) {
case _UserDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserDto value)?  $default,){
final _that = this;
switch (_that) {
case _UserDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'idp_id')  String idpId,  String name,  String email,  String language,  String? locale, @JsonKey(name: 'role_id')  String roleId, @JsonKey(name: 'role_name')  String roleName,  List<String> roles, @JsonKey(name: 'default_service')  String? defaultService, @JsonKey(name: 'auth_login_as')  bool authLoginAs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserDto() when $default != null:
return $default(_that.id,_that.idpId,_that.name,_that.email,_that.language,_that.locale,_that.roleId,_that.roleName,_that.roles,_that.defaultService,_that.authLoginAs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'idp_id')  String idpId,  String name,  String email,  String language,  String? locale, @JsonKey(name: 'role_id')  String roleId, @JsonKey(name: 'role_name')  String roleName,  List<String> roles, @JsonKey(name: 'default_service')  String? defaultService, @JsonKey(name: 'auth_login_as')  bool authLoginAs)  $default,) {final _that = this;
switch (_that) {
case _UserDto():
return $default(_that.id,_that.idpId,_that.name,_that.email,_that.language,_that.locale,_that.roleId,_that.roleName,_that.roles,_that.defaultService,_that.authLoginAs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'idp_id')  String idpId,  String name,  String email,  String language,  String? locale, @JsonKey(name: 'role_id')  String roleId, @JsonKey(name: 'role_name')  String roleName,  List<String> roles, @JsonKey(name: 'default_service')  String? defaultService, @JsonKey(name: 'auth_login_as')  bool authLoginAs)?  $default,) {final _that = this;
switch (_that) {
case _UserDto() when $default != null:
return $default(_that.id,_that.idpId,_that.name,_that.email,_that.language,_that.locale,_that.roleId,_that.roleName,_that.roles,_that.defaultService,_that.authLoginAs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserDto implements UserDto {
  const _UserDto({required this.id, @JsonKey(name: 'idp_id') required this.idpId, required this.name, required this.email, required this.language, required this.locale, @JsonKey(name: 'role_id') required this.roleId, @JsonKey(name: 'role_name') required this.roleName, required final  List<String> roles, @JsonKey(name: 'default_service') this.defaultService, @JsonKey(name: 'auth_login_as') required this.authLoginAs}): _roles = roles;
  factory _UserDto.fromJson(Map<String, dynamic> json) => _$UserDtoFromJson(json);

@override final  String id;
@override@JsonKey(name: 'idp_id') final  String idpId;
@override final  String name;
@override final  String email;
@override final  String language;
@override final  String? locale;
@override@JsonKey(name: 'role_id') final  String roleId;
@override@JsonKey(name: 'role_name') final  String roleName;
 final  List<String> _roles;
@override List<String> get roles {
  if (_roles is EqualUnmodifiableListView) return _roles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_roles);
}

@override@JsonKey(name: 'default_service') final  String? defaultService;
@override@JsonKey(name: 'auth_login_as') final  bool authLoginAs;

/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserDtoCopyWith<_UserDto> get copyWith => __$UserDtoCopyWithImpl<_UserDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserDto&&(identical(other.id, id) || other.id == id)&&(identical(other.idpId, idpId) || other.idpId == idpId)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.language, language) || other.language == language)&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.roleId, roleId) || other.roleId == roleId)&&(identical(other.roleName, roleName) || other.roleName == roleName)&&const DeepCollectionEquality().equals(other._roles, _roles)&&(identical(other.defaultService, defaultService) || other.defaultService == defaultService)&&(identical(other.authLoginAs, authLoginAs) || other.authLoginAs == authLoginAs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,idpId,name,email,language,locale,roleId,roleName,const DeepCollectionEquality().hash(_roles),defaultService,authLoginAs);

@override
String toString() {
  return 'UserDto(id: $id, idpId: $idpId, name: $name, email: $email, language: $language, locale: $locale, roleId: $roleId, roleName: $roleName, roles: $roles, defaultService: $defaultService, authLoginAs: $authLoginAs)';
}


}

/// @nodoc
abstract mixin class _$UserDtoCopyWith<$Res> implements $UserDtoCopyWith<$Res> {
  factory _$UserDtoCopyWith(_UserDto value, $Res Function(_UserDto) _then) = __$UserDtoCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'idp_id') String idpId, String name, String email, String language, String? locale,@JsonKey(name: 'role_id') String roleId,@JsonKey(name: 'role_name') String roleName, List<String> roles,@JsonKey(name: 'default_service') String? defaultService,@JsonKey(name: 'auth_login_as') bool authLoginAs
});




}
/// @nodoc
class __$UserDtoCopyWithImpl<$Res>
    implements _$UserDtoCopyWith<$Res> {
  __$UserDtoCopyWithImpl(this._self, this._then);

  final _UserDto _self;
  final $Res Function(_UserDto) _then;

/// Create a copy of UserDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? idpId = null,Object? name = null,Object? email = null,Object? language = null,Object? locale = freezed,Object? roleId = null,Object? roleName = null,Object? roles = null,Object? defaultService = freezed,Object? authLoginAs = null,}) {
  return _then(_UserDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,idpId: null == idpId ? _self.idpId : idpId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,locale: freezed == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as String?,roleId: null == roleId ? _self.roleId : roleId // ignore: cast_nullable_to_non_nullable
as String,roleName: null == roleName ? _self.roleName : roleName // ignore: cast_nullable_to_non_nullable
as String,roles: null == roles ? _self._roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>,defaultService: freezed == defaultService ? _self.defaultService : defaultService // ignore: cast_nullable_to_non_nullable
as String?,authLoginAs: null == authLoginAs ? _self.authLoginAs : authLoginAs // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
