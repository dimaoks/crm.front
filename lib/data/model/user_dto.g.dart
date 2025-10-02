// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserDto _$UserDtoFromJson(Map<String, dynamic> json) => _UserDto(
  id: json['id'] as String,
  idpId: json['idp_id'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  language: json['language'] as String,
  locale: json['locale'] as String?,
  roleId: json['role_id'] as String,
  roleName: json['role_name'] as String,
  roles: (json['roles'] as List<dynamic>).map((e) => e as String).toList(),
  defaultService: json['default_service'] as String?,
  authLoginAs: json['auth_login_as'] as bool,
);

Map<String, dynamic> _$UserDtoToJson(_UserDto instance) => <String, dynamic>{
  'id': instance.id,
  'idp_id': instance.idpId,
  'name': instance.name,
  'email': instance.email,
  'language': instance.language,
  'locale': instance.locale,
  'role_id': instance.roleId,
  'role_name': instance.roleName,
  'roles': instance.roles,
  'default_service': instance.defaultService,
  'auth_login_as': instance.authLoginAs,
};
