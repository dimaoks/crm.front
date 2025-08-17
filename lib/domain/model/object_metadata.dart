import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/data/model/object_metadata_dto.dart';
import 'package:platform_admin/domain/model/object_type.dart';

part 'object_metadata.freezed.dart';

@freezed
abstract class ObjectMetadata with _$ObjectMetadata {
  const ObjectMetadata._();

  const factory ObjectMetadata({
    required String id,
    required String label,
    required String apiName,
    required ObjectType type,
    required String description,
  }) = _ObjectMetadata;

  factory ObjectMetadata.fromDto(ObjectMetadataDto dto) => ObjectMetadata(
    id: dto.id,
    label: dto.label,
    apiName: dto.apiName,
    type: ObjectType.from(dto.type),
    description: dto.description,
  );
}
