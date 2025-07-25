import 'package:platform_admin/domain/model/permission_set.dart';

abstract class PermissionRepository {
  Future<List<PermissionSet>> getPermissionSets();
}
