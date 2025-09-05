import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/data/model/field_permission_dto.dart';

part 'field_metadata_dto.freezed.dart';
part 'field_metadata_dto.g.dart';

@freezed
abstract class FieldMetadataDto with _$FieldMetadataDto {
  const factory FieldMetadataDto({
    required String label,
    required String apiName,
    required String type,
    required String subtype,
    required bool? required,
    required Map<String, dynamic>? config,
    required List<FieldPermissionDto>? permissions,
    String? description,
  }) = _FieldMetadataDto;

  factory FieldMetadataDto.fromJson(Map<String, dynamic> json) => _$FieldMetadataDtoFromJson(json);
}
