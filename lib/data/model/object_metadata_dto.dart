import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/data/model/field_metadata_dto.dart';

part 'object_metadata_dto.freezed.dart';
part 'object_metadata_dto.g.dart';

@freezed
abstract class ObjectMetadataDto with _$ObjectMetadataDto {
  const factory ObjectMetadataDto({
    required String label,
    required String apiName,
    required bool isCustom,
    required String? description,
    List<FieldMetadataDto>? fields,
  }) = _ObjectMetadataDto;

  factory ObjectMetadataDto.fromJson(Map<String, dynamic> json) => _$ObjectMetadataDtoFromJson(json);
}
