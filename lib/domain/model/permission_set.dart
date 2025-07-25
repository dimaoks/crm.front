import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/data/model/permission_set_dto.dart';

part 'permission_set.freezed.dart';

@freezed
abstract class PermissionSet with _$PermissionSet {
  const factory PermissionSet({required String id, required String label}) = _PermissionSet;

  factory PermissionSet.fromDto(PermissionSetDto dto) => PermissionSet(id: dto.id, label: dto.label);
}
