import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_territory_models_config.freezed.dart';

@freezed
abstract class GetTerritoryModelsConfig with _$GetTerritoryModelsConfig {
  const factory GetTerritoryModelsConfig({required String? searchText, required int limit, required String? after}) =
      _GetTerritoryModelsConfig;

  factory GetTerritoryModelsConfig.firstPage({required String? searchText}) =>
      GetTerritoryModelsConfig(searchText: searchText, limit: pageSize, after: null);

  factory GetTerritoryModelsConfig.nextPagePage({required String? searchText, required String apiName}) =>
      GetTerritoryModelsConfig(searchText: searchText, limit: pageSize, after: apiName);

  static const int pageSize = 10;
}
