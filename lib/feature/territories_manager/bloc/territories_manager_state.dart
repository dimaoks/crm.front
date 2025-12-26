import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/territories/territory_list_item_model.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';

part 'territories_manager_state.freezed.dart';

@freezed
sealed class TerritoriesManagerState with _$TerritoriesManagerState {
  const factory TerritoriesManagerState.loading() = LoadingTerritoriesManagerState;

  const factory TerritoriesManagerState.loaded({
    required List<TerritoryModel> territoryModels,
    required TerritoryModel? selectedTerritory,
    required Map<TerritoryModel, LoadingState> loadingStates,
    required Map<TerritoryModel, List<TerritoryListItemModel>> territories,
    required bool isTerritoryModelsLastPage,
    required bool isLoadingTerritoryModels,
    String? searchText,
  }) = LoadedTerritoriesManagerState;

  const factory TerritoriesManagerState.error(String message) = ErrorTerritoriesManagerState;
}

extension LoadedTerritoriesManagerStateExt on LoadedTerritoriesManagerState {
  List<TerritoryListItemModel> get selectedTerritories {
    if (selectedTerritory == null || !territories.containsKey(selectedTerritory)) {
      return [];
    }
    return territories[selectedTerritory!] ?? [];
  }

  LoadingState get selectedTerritoryModelLoadingState {
    if (selectedTerritory == null || !loadingStates.containsKey(selectedTerritory)) {
      return LoadingState.idle;
    }
    return loadingStates[selectedTerritory!] ?? LoadingState.idle;
  }
}

enum LoadingState {
  /// Means nothing is loading
  idle,

  /// Means that loading is in progress
  loading,

  /// Means that loading has been completed and no any another items
  loaded,
}
