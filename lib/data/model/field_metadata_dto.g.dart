// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'field_metadata_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FieldMetadataDto _$FieldMetadataDtoFromJson(Map<String, dynamic> json) =>
    _FieldMetadataDto(
      label: json['label'] as String,
      apiName: json['apiName'] as String,
      type: json['type'] as String,
      subtype: json['subtype'] as String,
      required: json['required'] as bool?,
      config: json['config'] as Map<String, dynamic>?,
      permissions: (json['permissions'] as List<dynamic>?)
          ?.map((e) => FieldPermissionDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      description: json['description'] as String?,
    );

Map<String, dynamic> _$FieldMetadataDtoToJson(_FieldMetadataDto instance) =>
    <String, dynamic>{
      'label': instance.label,
      'apiName': instance.apiName,
      'type': instance.type,
      'subtype': instance.subtype,
      'required': instance.required,
      'config': instance.config,
      'permissions': instance.permissions,
      'description': instance.description,
    };
