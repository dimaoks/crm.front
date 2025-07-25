// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'permission_sets_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PermissionSetsResponse _$PermissionSetsResponseFromJson(
  Map<String, dynamic> json,
) => _PermissionSetsResponse(
  data: (json['data'] as List<dynamic>)
      .map((e) => PermissionSetDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PermissionSetsResponseToJson(
  _PermissionSetsResponse instance,
) => <String, dynamic>{'data': instance.data};
