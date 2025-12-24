import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_territory_models_config.freezed.dart';

@freezed
abstract class GetTerritoryModelsConfig with _$GetTerritoryModelsConfig {
  const factory GetTerritoryModelsConfig({required int limit, required String? after}) = _GetTerritoryModelsConfig;

  factory GetTerritoryModelsConfig.firstPage() => const GetTerritoryModelsConfig(limit: pageSize, after: null);

  factory GetTerritoryModelsConfig.nextPagePage({required String apiName}) =>
      GetTerritoryModelsConfig(limit: pageSize, after: apiName);

  static const int pageSize = 20;
}
