import 'package:platform_admin/data/model/object_metadata_dto.dart';
import 'package:platform_admin/data/model/permission_set_dto.dart';
import 'package:platform_admin/data/network/metadata_api.dart';
import 'package:platform_admin/domain/source/remote/metadata_remote_data_source.dart';

final class MetadataRemoteDataSourceImpl implements MetadataRemoteDataSource {
  const MetadataRemoteDataSourceImpl({required MetadataApi metadataApi}) : _metadataApi = metadataApi;

  final MetadataApi _metadataApi;

  @override
  Future<List<ObjectMetadataDto>> getObjects() => _metadataApi.getObjects();

  @override
  Future<ObjectMetadataDto> getObjectByApiName(String objectApiName) => _metadataApi.getObjectByApiName(objectApiName);

  @override
  Future<List<PermissionSetDto>> getPermissionSets() => _metadataApi.getPermissionSets();

  @override
  Future<bool> deleteField({required String objectApiName, required String fieldApiName}) =>
      _metadataApi.deleteField(objectApiName: objectApiName, fieldApiName: fieldApiName);

  @override
  Future<bool> deployMetadataComponents({required String label, required List<Map<String, dynamic>> components}) =>
      _metadataApi.deployMetadataComponents(label: label, components: components);
}
