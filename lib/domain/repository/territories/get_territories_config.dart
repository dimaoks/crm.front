import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';

part 'get_territories_config.freezed.dart';

@freezed
abstract class GetTerritoriesConfig with _$GetTerritoriesConfig {
  const factory GetTerritoriesConfig({required TerritoryModel territoryModel, required int page, required int limit}) =
      _GetTerritoriesConfig;

  factory GetTerritoriesConfig.firstPage({required TerritoryModel territoryModel}) =>
      GetTerritoriesConfig(territoryModel: territoryModel, limit: pageSize, page: 1);

  factory GetTerritoriesConfig.nextPage({required TerritoryModel territoryModel, required int page}) =>
      GetTerritoriesConfig(territoryModel: territoryModel, limit: pageSize, page: page);

  static const int pageSize = 20;
}
