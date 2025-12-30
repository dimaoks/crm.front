import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/sort_field.dart';
import 'package:platform_admin/domain/model/sort_order.dart';
import 'package:platform_admin/domain/model/territories/territory_list_item_model.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';
import 'package:platform_admin/domain/repository/territories/get_territories_config.dart';

part 'territories_manager_state.freezed.dart';

@freezed
sealed class TerritoriesManagerState with _$TerritoriesManagerState {
  const factory TerritoriesManagerState.loading() = LoadingTerritoriesManagerState;

  const factory TerritoriesManagerState.loaded({
    required List<TerritoryModel> territoryModels,
    required TerritoryModel? selectedTerritory,
    required Map<TerritoryListItemModel, (LoadingState, List<TerritoryListItemModel>)> territories,
    required bool isTerritoryModelsLastPage,
    required bool isLoadingTerritoryModels,
    required bool isLoadingTerritories,
    required bool isTerritoryModelsSearchActive,
    required bool isTerritoriesSearchActive,
    required SortOrder sortOrder,
    required SortField sortField,
    String? territoryModelsSearchText,
    String? territoriesItemsSearchText,
  }) = LoadedTerritoriesManagerState;

  const factory TerritoriesManagerState.error(String message) = ErrorTerritoriesManagerState;
}

extension LoadedTerritoriesManagerStateExt on LoadedTerritoriesManagerState {
  (LoadingState, List<TerritoryListItemModel>) getTerritoriesRecord({TerritoryListItemModel? parent}) {
    final key = parent ?? TerritoryListItemModel.root();

    if (territories.containsKey(key)) {
      return territories[key]!;
    }

    return territories[parent] ?? (LoadingState.idle, []);
  }
}

enum LoadingState {
  /// Means nothing is loading
  idle,

  /// Means that loading is in progress
  loadingFirstPage,

  /// Means that loading next page is in progress
  loadingNextPage,

  /// Means that loading has been completed and no any another items
  loaded,
}
