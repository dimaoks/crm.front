import 'package:platform_admin/data/model/permission_set_dto.dart';

abstract class PermissionRemoteDataSource {
  Future<List<PermissionSetDto>> getPermissionSets();
}
