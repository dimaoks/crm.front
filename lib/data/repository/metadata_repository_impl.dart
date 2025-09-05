import 'package:platform_admin/domain/model/object_metadata.dart';
import 'package:platform_admin/domain/model/permission_set.dart';
import 'package:platform_admin/domain/repository/metadata_repository.dart';
import 'package:platform_admin/domain/source/remote/metadata_remote_data_source.dart';

final class MetadataRepositoryImpl implements MetadataRepository {
  final MetadataRemoteDataSource _remoteDataSource;

  const MetadataRepositoryImpl({required MetadataRemoteDataSource remoteDataSource})
    : _remoteDataSource = remoteDataSource;

  @override
  Future<List<ObjectMetadata>> getObjects() async {
    final objectDtos = await _remoteDataSource.getObjects();
    return objectDtos.map((dto) => ObjectMetadata.fromDto(dto)).toList();
  }

  @override
  Future<ObjectMetadata?> getObjectByApiName(String objectId) async {
    final objectDto = await _remoteDataSource.getObjectByApiName(objectId);
    return ObjectMetadata.fromDto(objectDto);
  }

  @override
  Future<List<PermissionSet>> getPermissionSets() async {
    final permissionSetDtos = await _remoteDataSource.getPermissionSets();
    return permissionSetDtos.map(PermissionSet.fromDto).toList();
  }

  @override
  Future<bool> deleteField({required String objectApiName, required String fieldApiName}) async =>
      await _remoteDataSource.deleteField(objectApiName: objectApiName, fieldApiName: fieldApiName);

  @override
  Future<bool> deployMetadataComponents({required String label, required List<Map<String, dynamic>> components}) =>
      _remoteDataSource.deployMetadataComponents(label: label, components: components);
}
