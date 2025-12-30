import 'package:platform_admin/domain/model/territories/territory_list_item_model.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';
import 'package:platform_admin/domain/repository/territories/add_territory_config.dart';
import 'package:platform_admin/domain/repository/territories/get_territories_config.dart';
import 'package:platform_admin/domain/repository/territories/get_territory_models_config.dart';
import 'package:platform_admin/domain/repository/territories/update_territory_config.dart';

abstract class TerritoriesRepository {
  Future<List<TerritoryModel>> getTerritoryModels({required GetTerritoryModelsConfig config});

  Future<List<TerritoryListItemModel>> getTerritories({required GetTerritoriesConfig config});

  Future<TerritoryModel> addTerritoryModel({required AddTerritoryConfig config});

  Future<TerritoryModel> updateTerritoryModel({required UpdateTerritoryConfig config});
}
