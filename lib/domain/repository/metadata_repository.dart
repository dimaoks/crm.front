import 'package:platform_admin/domain/model/object_metadata.dart';
import 'package:platform_admin/domain/model/permission_set.dart';

abstract class MetadataRepository {
  const MetadataRepository();

  Future<List<ObjectMetadata>> getObjects();

  Future<ObjectMetadata?> getObjectByApiName(String objectApiName);

  Future<List<PermissionSet>> getPermissionSets();

  Future<bool> deleteField({required String objectApiName, required String fieldApiName});

  Future<bool> deployMetadataComponents({required String label, required List<Map<String, dynamic>> components});
}
