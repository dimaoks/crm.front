// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'field_permission_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FieldPermissionDto _$FieldPermissionDtoFromJson(Map<String, dynamic> json) =>
    _FieldPermissionDto(
      permissionSetApiName: json['permissionSetApiName'] as String,
      read: json['read'] as bool?,
      write: json['write'] as bool?,
    );

Map<String, dynamic> _$FieldPermissionDtoToJson(_FieldPermissionDto instance) =>
    <String, dynamic>{
      'permissionSetApiName': instance.permissionSetApiName,
      'read': instance.read,
      'write': instance.write,
    };
