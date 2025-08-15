import 'package:platform_admin/data/model/permission_set_dto.dart';
import 'package:platform_admin/domain/source/remote/permission_remote_data_source.dart';

final class PermissionRemoteDataSourceImpl extends PermissionRemoteDataSource {
  const PermissionRemoteDataSourceImpl();

  @override
  Future<List<PermissionSetDto>> getPermissionSets() async => [
    const PermissionSetDto(id: 'perm_set_admin_001', label: 'System Administrator'),
    const PermissionSetDto(id: 'perm_set_medical_rep_002', label: 'Medical Rep'),
    const PermissionSetDto(id: 'perm_set_msl_003', label: 'Medical Science Liaison'),
  ];
}
