import 'package:get_it/get_it.dart';
import 'package:platform_admin/common/di/di_module.dart';
import 'package:platform_admin/data/repository/metadata_repository_impl.dart';
import 'package:platform_admin/data/repository/permission_repository_impl.dart';
import 'package:platform_admin/data/source/remote/metadata_remote_data_source_impl.dart';
import 'package:platform_admin/data/source/remote/permission_remote_data_source_impl.dart';

final class FieldCreatorModule extends DiModule {
  const FieldCreatorModule();

  static const _scopeName = 'field_creator_module';

  @override
  T get<T extends Object>() => GetIt.instance.get<T>();

  @override
  void registerScope() {
    final getIt = GetIt.instance;
    final hasScope = getIt.hasScope(_scopeName);
    if (hasScope) return;

    getIt.pushNewScope(scopeName: _scopeName);

    getIt.registerCachedFactory(
      () => const PermissionRepositoryImpl(remoteDataSource: PermissionRemoteDataSourceImpl()),
    );
    getIt.registerCachedFactory(() => const MetadataRepositoryImpl(remoteDataSource: MetadataRemoteDataSourceImpl()));
  }

  @override
  void unregisterScope() {
    final getIt = GetIt.instance;
    getIt.dropScope(_scopeName);
  }
}
