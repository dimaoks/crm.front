import 'package:platform_admin/data/model/object_metadata_dto.dart';
import 'package:platform_admin/data/model/permission_set_dto.dart';

abstract class MetadataRemoteDataSource {
  const MetadataRemoteDataSource();

  Future<List<ObjectMetadataDto>> getObjects();

  Future<ObjectMetadataDto> getObjectByApiName(String objectApiName);

  Future<List<PermissionSetDto>> getPermissionSets();

  Future<bool> deleteField({required String objectApiName, required String fieldApiName});

  Future<bool> deployMetadataComponents({required String label, required List<Map<String, dynamic>> components});
}
