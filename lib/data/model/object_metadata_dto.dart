import 'package:freezed_annotation/freezed_annotation.dart';

part 'object_metadata_dto.freezed.dart';
part 'object_metadata_dto.g.dart';

@freezed
abstract class ObjectMetadataDto with _$ObjectMetadataDto {
  const factory ObjectMetadataDto({required String label, required String apiName}) = _ObjectMetadataDto;

  factory ObjectMetadataDto.fromJson(Map<String, dynamic> json) => _$ObjectMetadataDtoFromJson(json);
}
