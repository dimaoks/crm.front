import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/data/model/object_metadata_dto.dart';
import 'package:platform_admin/domain/model/field_metadata.dart';
import 'package:platform_admin/domain/model/object_type.dart';

part 'object_metadata.freezed.dart';

@freezed
abstract class ObjectMetadata with _$ObjectMetadata {
  const ObjectMetadata._();

  const factory ObjectMetadata({
    required String label,
    required String apiName,
    required ObjectType type,
    required String description,
    List<FieldMetadata>? fields,
  }) = _ObjectMetadata;

  factory ObjectMetadata.empty() =>
      const ObjectMetadata(label: '', apiName: '', type: ObjectType.custom, description: '');

  factory ObjectMetadata.fromDto(ObjectMetadataDto dto) => ObjectMetadata(
    label: dto.label,
    apiName: dto.apiName,
    type: ObjectType.from(dto.isCustom),
    description: dto.description ?? '',
    fields: dto.fields?.map(FieldMetadata.fromDto).toList(),
  );
}
