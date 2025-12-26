import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/bloc/base_bloc.dart';
import 'package:platform_admin/common/bloc/bloc_concurrency/debounce.dart';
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
    on<LoadTerritoryModelsEvent>(_onLoadTerritoryModelsEvent, transformer: debounce(const Duration(milliseconds: 300)));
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
      final needLoad = event.reset || state is! LoadedTerritoriesManagerState || (!state.isTerritoryModelsLastPage);
      if (!needLoad) {
        return;
      }

      if (state is LoadedTerritoriesManagerState) {
        emit(
          state.copyWith(
            isLoadingTerritoryModels: true,
            territoryModelsSearchText: event.searchText,
            territoryModels: event.reset ? [] : state.territoryModels,
          ),
        );
      }

      final loadFirstPage = event.reset || state is! LoadedTerritoriesManagerState || state.territoryModels.isEmpty;
      final lastLoadedModel = state is LoadedTerritoriesManagerState ? state.territoryModels.firstOrNull : null;
      final territories = loadFirstPage || lastLoadedModel == null
          ? await _territoriesRepository.getTerritoryModels(
              config: GetTerritoryModelsConfig.firstPage(searchText: event.searchText),
            )
          : await _territoriesRepository.getTerritoryModels(
              config: GetTerritoryModelsConfig.nextPagePage(
                searchText: event.searchText,
                apiName: lastLoadedModel.apiName,
              ),
            );

      state = this.state;
      final isLastPage = territories.length < GetTerritoryModelsConfig.pageSize;
      if (state is LoadedTerritoriesManagerState) {
        final updatedTerritories = loadFirstPage
            ? territories
            : (List<TerritoryModel>.from(state.territoryModels)..addAll(territories));
        final selectedPresent = updatedTerritories.contains(state.selectedTerritory);
        final selectedTerritory = selectedPresent ? state.selectedTerritory : updatedTerritories.firstOrNull;
        emit(
          state.copyWith(
            territoryModels: updatedTerritories,
            isTerritoryModelsLastPage: isLastPage,
            isLoadingTerritoryModels: false,
            selectedTerritory: selectedTerritory,
          ),
        );
        if (!selectedPresent && selectedTerritory != null) {
          add(LoadTerritoriesEvent(model: selectedTerritory, parent: null));
        }
      } else {
        emit(
          TerritoriesManagerState.loaded(
            territoryModels: territories,
            selectedTerritory: territories.firstOrNull,
            territories: {},
            isTerritoryModelsLastPage: isLastPage,
            isLoadingTerritoryModels: false,
          ),
        );
        if (territories.firstOrNull != null) {
          add(LoadTerritoriesEvent(model: territories.first, parent: null));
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
      emit(state.copyWith(selectedTerritory: event.model, territories: {}));
      add(LoadTerritoriesEvent(model: event.model, parent: null));
    }
  }

  Future<void> _onLoadTerritoriesEvent(LoadTerritoriesEvent event, Emitter<TerritoriesManagerState> emit) async {
    var state = this.state;

    if (state is LoadedTerritoriesManagerState) {
      final key = event.parent ?? TerritoryListItemModel.root();
      final territoriesRecord = state.getTerritoriesRecord(parent: key);

      if (territoriesRecord.$1 == LoadingState.idle) {
        final territories = Map<TerritoryListItemModel, (LoadingState, List<TerritoryListItemModel>)>.from(
          state.territories,
        );
        final isFirstPage = territoriesRecord.$2.isEmpty;
        territories[key] = (
          isFirstPage ? LoadingState.loadingFirstPage : LoadingState.loadingNextPage,
          territoriesRecord.$2,
        );
        emit(state.copyWith(territories: territories));

        final result = await _territoriesRepository.getTerritories(
          config: GetTerritoriesConfig.firstPage(
            territoryModel: event.model,
            parent: event.parent,
            // TODO: need implement logic with search
            searchText: '',
          ),
        );

        state = this.state;

        if (state is LoadedTerritoriesManagerState) {
          final territories = Map<TerritoryListItemModel, (LoadingState, List<TerritoryListItemModel>)>.from(
            state.territories,
          );
          territories[key] = (
            result.length < GetTerritoriesConfig.pageSize ? LoadingState.loaded : LoadingState.idle,
            [...territoriesRecord.$2, ...result],
          );
          emit(state.copyWith(territories: territories));
        }
      }
    }
  }
}
