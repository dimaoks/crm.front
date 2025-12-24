import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/bloc/base_bloc.dart';
import 'package:platform_admin/domain/model/territories/territory_list_item_model.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';
import 'package:platform_admin/domain/repository/territories/get_territories_config.dart';
import 'package:platform_admin/domain/repository/territories/get_territory_models_config.dart';
import 'package:platform_admin/domain/repository/territories/territories_repository.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_event.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_state.dart';

final class TerritoriesManagerBloc extends BaseBloc<TerritoriesManagerEvent, TerritoriesManagerState> {
  TerritoriesManagerBloc({required TerritoriesRepository territoriesRepository})
    : _territoriesRepository = territoriesRepository,
      super(const TerritoriesManagerState.loading()) {
    on<LoadTerritoryModelsEvent>(_onLoadTerritoryModelsEvent);
    on<SelectTerritoryModelEvent>(_onSelectTerritoryModelEvent);
    on<LoadTerritoriesEvent>(_onLoadTerritoriesEvent);
  }

  final TerritoriesRepository _territoriesRepository;

  Future<void> _onLoadTerritoryModelsEvent(
    LoadTerritoryModelsEvent event,
    Emitter<TerritoriesManagerState> emit,
  ) async {
    await executeLogic(() async {
      var state = this.state;
      final needLoad = state is! LoadedTerritoriesManagerState || (!state.isTerritoryModelsLastPage);
      if (!needLoad) {
        return;
      }

      final loadFirstPage = state is! LoadedTerritoriesManagerState || state.territoryModels.isEmpty;
      final lastLoadedModel = state is LoadedTerritoriesManagerState ? state.territoryModels.firstOrNull : null;
      final territories = loadFirstPage || lastLoadedModel == null
          ? await _territoriesRepository.getTerritoryModels(config: GetTerritoryModelsConfig.firstPage())
          : await _territoriesRepository.getTerritoryModels(
              config: GetTerritoryModelsConfig.nextPagePage(apiName: lastLoadedModel.apiName),
            );

      state = this.state;
      final isLatPage = territories.length < GetTerritoryModelsConfig.pageSize;
      if (state is LoadedTerritoriesManagerState && !loadFirstPage) {
        final updatedTerritories = List<TerritoryModel>.from(state.territoryModels)..addAll(territories);
        emit(state.copyWith(territoryModels: updatedTerritories, isTerritoryModelsLastPage: isLatPage));
      } else {
        emit(
          TerritoriesManagerState.loaded(
            territoryModels: territories,
            selectedTerritory: territories.firstOrNull,
            loadingStates: {},
            territories: {},
            isTerritoryModelsLastPage: isLatPage,
          ),
        );
        if (territories.firstOrNull != null) {
          add(LoadTerritoriesEvent(model: territories.first));
        }
      }
    }, onError: (error, exception, stackTrace) => emit(TerritoriesManagerState.error(error.toString())));
  }

  Future<void> _onSelectTerritoryModelEvent(
    SelectTerritoryModelEvent event,
    Emitter<TerritoriesManagerState> emit,
  ) async {
    final state = this.state;

    if (state is LoadedTerritoriesManagerState) {
      emit(state.copyWith(selectedTerritory: event.model));
      add(LoadTerritoriesEvent(model: event.model));
    }
  }

  Future<void> _onLoadTerritoriesEvent(LoadTerritoriesEvent event, Emitter<TerritoriesManagerState> emit) async {
    var state = this.state;

    if (state is LoadedTerritoriesManagerState) {
      final loadingState = state.loadingStates[event.model] ?? LoadingState.idle;

      if (loadingState == LoadingState.idle) {
        final loadingStates = Map<TerritoryModel, LoadingState>.from(state.loadingStates);
        loadingStates[event.model] = LoadingState.loading;
        emit(state.copyWith(loadingStates: loadingStates));

        final result = await _territoriesRepository.getTerritories(
          config: GetTerritoriesConfig.firstPage(territoryModel: event.model),
        );

        state = this.state;

        if (state is LoadedTerritoriesManagerState) {
          final territories = Map<TerritoryModel, List<TerritoryListItemModel>>.from(state.territories);
          territories[event.model] = result;

          final loadingStates = Map<TerritoryModel, LoadingState>.from(state.loadingStates);
          loadingStates[event.model] = result.length < GetTerritoriesConfig.pageSize
              ? LoadingState.loaded
              : LoadingState.idle;
          emit(state.copyWith(territories: territories, loadingStates: loadingStates));
        }
      }
    }
  }
}
