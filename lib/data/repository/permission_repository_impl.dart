import 'package:platform_admin/domain/model/permission_set.dart';
import 'package:platform_admin/domain/repository/permission_repository.dart';
import 'package:platform_admin/domain/source/remote/permission_remote_data_source.dart';

final class PermissionRepositoryImpl extends PermissionRepository {
  const PermissionRepositoryImpl({required PermissionRemoteDataSource remoteDataSource})
    : _remoteDataSource = remoteDataSource;

  final PermissionRemoteDataSource _remoteDataSource;

  @override
  Future<List<PermissionSet>> getPermissionSets() async {
    final permissionSetDtos = await _remoteDataSource.getPermissionSets();

    return permissionSetDtos.map(PermissionSet.fromDto).toList();
  }
}
