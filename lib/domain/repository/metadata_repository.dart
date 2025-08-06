import 'package:platform_admin/domain/model/object_metadata.dart';

abstract class MetadataRepository {
  const MetadataRepository();

  Future<List<ObjectMetadata>> getObjects();
}
