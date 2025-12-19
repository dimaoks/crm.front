import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';

part 'territories_manager_state.freezed.dart';

@freezed
sealed class TerritoriesManagerState with _$TerritoriesManagerState {
  const factory TerritoriesManagerState.loading() = LoadingTerritoriesManagerState;

  const factory TerritoriesManagerState.loaded({
    required List<TerritoryModel> territories,
    TerritoryModel? selectedTerritory,
  }) = LoadedTerritoriesManagerState;

  const factory TerritoriesManagerState.error(String message) = ErrorTerritoriesManagerState;
}
