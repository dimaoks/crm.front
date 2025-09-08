import 'package:freezed_annotation/freezed_annotation.dart';

part 'field_permission_dto.freezed.dart';
part 'field_permission_dto.g.dart';

@freezed
abstract class FieldPermissionDto with _$FieldPermissionDto {
  const factory FieldPermissionDto({required String permissionSetApiName, required bool? read, required bool? write}) =
      _FieldPermissionDto;

  factory FieldPermissionDto.fromJson(Map<String, dynamic> json) => _$FieldPermissionDtoFromJson(json);
}
