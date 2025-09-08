import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/data/model/field_permission_dto.dart';
import 'package:platform_admin/domain/model/permission_set.dart';

part 'field_permission.freezed.dart';

@freezed
abstract class FieldPermission with _$FieldPermission {
  const FieldPermission._();

  const factory FieldPermission({required String id, @Default(false) bool read, @Default(false) bool write}) =
      _FieldPermission;

  factory FieldPermission.fromPermissionSet(PermissionSet permissionSet) =>
      FieldPermission(id: permissionSet.id, read: false, write: false);

  factory FieldPermission.fromDto(FieldPermissionDto dto) =>
      FieldPermission(id: dto.permissionSetApiName, read: dto.read ?? false, write: dto.write ?? false);

  Map<String, dynamic> toJson() => {'id': id, 'read': read, 'write': write};
}
