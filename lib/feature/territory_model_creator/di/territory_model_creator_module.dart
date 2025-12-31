import 'package:get_it/get_it.dart';
import 'package:platform_admin/common/di/di_module.dart';

final class TerritoryModelCreatorModule extends DiModule {
  const TerritoryModelCreatorModule();

  static const _scopeName = 'territory_model_creator_module';

  @override
  T get<T extends Object>() => GetIt.instance.get<T>();

  @override
  void registerScope() {
    final getIt = GetIt.instance;
    final hasScope = getIt.hasScope(_scopeName);
    if (hasScope) return;

    getIt.pushNewScope(scopeName: _scopeName);
  }

  @override
  void unregisterScope() {
    final getIt = GetIt.instance;
    getIt.dropScope(_scopeName);
  }
}