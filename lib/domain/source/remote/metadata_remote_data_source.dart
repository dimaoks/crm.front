import 'package:platform_admin/data/model/object_metadata_dto.dart';

abstract class MetadataRemoteDataSource {
  const MetadataRemoteDataSource();

  Future<List<ObjectMetadataDto>> getObjects();
}
