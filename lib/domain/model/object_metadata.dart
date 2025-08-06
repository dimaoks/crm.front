import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/data/model/object_metadata_dto.dart';

part 'object_metadata.freezed.dart';

@freezed
abstract class ObjectMetadata with _$ObjectMetadata {
  const ObjectMetadata._();

  const factory ObjectMetadata({required String label, required String apiName}) = _ObjectMetadata;

  factory ObjectMetadata.fromDto(ObjectMetadataDto dto) => ObjectMetadata(label: dto.label, apiName: dto.apiName);
}
