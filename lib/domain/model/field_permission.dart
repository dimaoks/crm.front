import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/permission_set.dart';

part 'field_permission.freezed.dart';

@freezed
abstract class FieldPermission with _$FieldPermission {
  const FieldPermission._();

  const factory FieldPermission({required String id, @Default(false) bool read, @Default(false) bool write}) =
      _FieldPermission;

  factory FieldPermission.fromPermissionSet(PermissionSet permissionSet) =>
      FieldPermission(id: permissionSet.id, read: false, write: false);

  Map<String, dynamic> toJson() => {'id': id, 'read': read, 'write': write};
}
