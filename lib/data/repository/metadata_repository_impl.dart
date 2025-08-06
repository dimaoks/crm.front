import 'package:platform_admin/domain/model/object_metadata.dart';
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
}
