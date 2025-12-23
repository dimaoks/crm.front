import 'package:get_it/get_it.dart';
import 'package:platform_admin/common/di/di_module.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/data/network/metadata_api.dart';
import 'package:platform_admin/data/network/network_client.dart';
import 'package:platform_admin/data/repository/metadata_repository_impl.dart';
import 'package:platform_admin/data/repository/territories/territories_repository_impl.dart';
import 'package:platform_admin/data/source/remote/metadata_remote_data_source_impl.dart';
import 'package:platform_admin/data/storage/local_storage_service.dart';
import 'package:platform_admin/domain/repository/metadata_repository.dart';
import 'package:platform_admin/domain/repository/territories/territories_repository.dart';
import 'package:platform_admin/domain/source/remote/metadata_remote_data_source.dart';

final class AppModule extends DiModule {
  const AppModule();

  static const _scopeName = 'app_module';

  @override
  T get<T extends Object>() => GetIt.instance.get<T>();

  @override
  Future<void> registerScope() async {
    final getIt = GetIt.instance;
    final hasScope = getIt.hasScope(_scopeName);
    if (hasScope) return;

    getIt.pushNewScope(scopeName: _scopeName);

    getIt.registerSingleton<LocalStorageService>(LocalStorageServiceImpl());

    getIt.registerSingleton<NetworkClient>(NetworkClient.setup(getIt<LocalStorageService>()));
    getIt.registerSingleton<MetadataApi>(getIt<NetworkClient>().metadataApi);

    getIt.registerSingleton<MetadataRemoteDataSource>(MetadataRemoteDataSourceImpl(metadataApi: getIt<MetadataApi>()));
    getIt.registerSingleton<MetadataRepository>(
      MetadataRepositoryImpl(remoteDataSource: getIt<MetadataRemoteDataSource>()),
    );
    getIt.registerSingleton<TerritoriesRepository>(TerritoriesRepositoryImpl());

    await L10n.load(localizationApi: getIt<NetworkClient>().localizationApi, userApi: getIt<NetworkClient>().userApi);
  }

  @override
  void unregisterScope() {
    final getIt = GetIt.instance;
    getIt.dropScope(_scopeName);
  }
}
