// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'picklist_option_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PicklistOptionDto _$PicklistOptionDtoFromJson(Map<String, dynamic> json) =>
    _PicklistOptionDto(
      label: json['label'] as String,
      apiName: json['api_name'] as String,
      isDefault: json['is_default'] as bool,
    );

Map<String, dynamic> _$PicklistOptionDtoToJson(_PicklistOptionDto instance) =>
    <String, dynamic>{
      'label': instance.label,
      'api_name': instance.apiName,
      'is_default': instance.isDefault,
    };
