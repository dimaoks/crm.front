import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/sort_field.dart';
import 'package:platform_admin/domain/model/sort_order.dart';
import 'package:platform_admin/domain/model/territories/territory_list_item_model.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';
import 'package:platform_admin/domain/repository/territories/get_territories_config.dart';

part 'territories_manager_event.freezed.dart';

@freezed
sealed class TerritoriesManagerEvent with _$TerritoriesManagerEvent {
  const factory TerritoriesManagerEvent.loadTerritoryModels({required bool reset, String? searchText}) =
      LoadTerritoryModelsEvent;

  const factory TerritoriesManagerEvent.selectTerritoryModel({required TerritoryModel model}) =
      SelectTerritoryModelEvent;

  const factory TerritoriesManagerEvent.loadTerritories({
    required bool reset,
    required TerritoryModel model,
    required TerritoryListItemModel? parent,
    String? searchText,
  }) = LoadTerritoriesEvent;

  const factory TerritoriesManagerEvent.updateTerritoryModelsSearchActive({required bool value}) =
      UpdateTerritoryModelsSearchActiveEvent;

  const factory TerritoriesManagerEvent.updateTerritoriesSearchActive({required bool value}) =
      UpdateTerritoriesSearchActiveEvent;

  const factory TerritoriesManagerEvent.updateSortOrder({required SortOrder value}) = UpdateSortOrderEvent;

  const factory TerritoriesManagerEvent.updateSortField({required SortField value}) = UpdateSortFieldEvent;
}
