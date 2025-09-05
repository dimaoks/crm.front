import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/data/model/field_metadata_dto.dart';
import 'package:platform_admin/domain/model/field_permission.dart';
import 'package:platform_admin/domain/model/field_subtype.dart';

part 'field_metadata.freezed.dart';

@freezed
abstract class FieldMetadata with _$FieldMetadata {
  const factory FieldMetadata({
    required String label,
    required String apiName,
    required String type,
    required FieldSubtype? subtype,
    required String description,
    required bool required,
    required Map<String, dynamic> config,
    required List<FieldPermission> permissions,
  }) = _FieldMetadata;

  factory FieldMetadata.fromDto(FieldMetadataDto dto) => FieldMetadata(
    label: dto.label,
    apiName: dto.apiName,
    type: dto.type,
    subtype: FieldSubtype.from(dto.subtype),
    description: dto.description ?? '',
    required: dto.required ?? false,
    config: dto.config ?? {},
    permissions: dto.permissions?.map(FieldPermission.fromDto).toList() ?? [],
  );
}
