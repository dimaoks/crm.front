import 'package:freezed_annotation/freezed_annotation.dart';

part 'permission_set_dto.freezed.dart';
part 'permission_set_dto.g.dart';

@freezed
abstract class PermissionSetDto with _$PermissionSetDto {
  const factory PermissionSetDto({required String id, required String label}) = _PermissionSetDto;

  factory PermissionSetDto.fromJson(Map<String, dynamic> json) => _$PermissionSetDtoFromJson(json);
}
