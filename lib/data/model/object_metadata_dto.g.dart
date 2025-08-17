// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'object_metadata_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ObjectMetadataDto _$ObjectMetadataDtoFromJson(Map<String, dynamic> json) =>
    _ObjectMetadataDto(
      id: json['id'] as String,
      label: json['label'] as String,
      apiName: json['apiName'] as String,
      type: json['type'] as String,
      description: json['description'] as String,
    );

Map<String, dynamic> _$ObjectMetadataDtoToJson(_ObjectMetadataDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'apiName': instance.apiName,
      'type': instance.type,
      'description': instance.description,
    };
