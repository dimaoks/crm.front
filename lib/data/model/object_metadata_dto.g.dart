// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'object_metadata_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ObjectMetadataDto _$ObjectMetadataDtoFromJson(Map<String, dynamic> json) =>
    _ObjectMetadataDto(
      label: json['label'] as String,
      apiName: json['apiName'] as String,
      isCustom: json['isCustom'] as bool,
      description: json['description'] as String?,
      fields: (json['fields'] as List<dynamic>?)
          ?.map((e) => FieldMetadataDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ObjectMetadataDtoToJson(_ObjectMetadataDto instance) =>
    <String, dynamic>{
      'label': instance.label,
      'apiName': instance.apiName,
      'isCustom': instance.isCustom,
      'description': instance.description,
      'fields': instance.fields,
    };
