import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/bloc/base_bloc.dart';
import 'package:platform_admin/common/bloc/bloc_concurrency/debounce.dart';
import 'package:platform_admin/common/bloc/bloc_concurrency/debounce_if.dart';
import 'package:platform_admin/domain/model/sort_field.dart';
import 'package:platform_admin/domain/model/sort_order.dart';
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
    on<LoadTerritoriesEvent>(
      _onLoadTerritoriesEvent,
      transformer: debounceIf<LoadTerritoriesEvent>((e) => e.reset, const Duration(milliseconds: 300)),
    );
    on<UpdateTerritoryModelsSearchActiveEvent>(_onUpdateTerritoryModelsSearchActiveEvent);
    on<UpdateTerritoriesSearchActiveEvent>(_onUpdateTerritoriesSearchActiveEvent);
    on<UpdateSortOrderEvent>(_onUpdateSortOrderEvent, transformer: debounce(const Duration(milliseconds: 300)));
    on<UpdateSortFieldEvent>(_onUpdateSortFieldEvent, transformer: debounce(const Duration(milliseconds: 300)));
  }

  Future<void> _onUpdateSortFieldEvent(UpdateSortFieldEvent event, Emitter<TerritoriesManagerState> emit) async {
    final state = this.state;

    if (state is LoadedTerritoriesManagerState) {
      emit(state.copyWith(sortField: event.value));
      final selectedTerritory = state.selectedTerritory;
      if (selectedTerritory != null) {
        add(LoadTerritoriesEvent(model: selectedTerritory, parent: null, reset: true));
      }
    }
  }

  Future<void> _onUpdateSortOrderEvent(UpdateSortOrderEvent event, Emitter<TerritoriesManagerState> emit) async {
    final state = this.state;

    if (state is LoadedTerritoriesManagerState) {
      emit(state.copyWith(sortOrder: event.value));
      final selectedTerritory = state.selectedTerritory;
      if (selectedTerritory != null) {
        add(LoadTerritoriesEvent(model: selectedTerritory, parent: null, reset: true));
      }
    }
  }

  final TerritoriesRepository _territoriesRepository;
  int _territoriesEpoch = 0;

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
        if (event.reset && (event.searchText ?? '') == (state.territoryModelsSearchText ?? '')) {
          return;
        }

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
          add(LoadTerritoriesEvent(model: selectedTerritory, parent: null, reset: true));
        }
      } else {
        emit(
          TerritoriesManagerState.loaded(
            territoryModels: territories,
            selectedTerritory: territories.firstOrNull,
            territories: {},
            isTerritoryModelsLastPage: isLastPage,
            isLoadingTerritoryModels: false,
            isLoadingTerritories: false,
            isTerritoryModelsSearchActive: false,
            isTerritoriesSearchActive: false,
            sortOrder: SortOrder.ascending,
            sortField: SortField.territory,
          ),
        );
        if (territories.firstOrNull != null) {
          add(LoadTerritoriesEvent(model: territories.first, parent: null, reset: true));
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
      add(LoadTerritoriesEvent(model: event.model, parent: null, reset: true));
    }
  }

  Future<void> _onLoadTerritoriesEvent(LoadTerritoriesEvent event, Emitter<TerritoriesManagerState> emit) async {
    // If reset=true — invalidate ALL previous in-flight requests
    final int myEpoch = event.reset ? ++_territoriesEpoch : _territoriesEpoch;
    bool isStale() => myEpoch != _territoriesEpoch;

    await executeLogic(() async {
      var state = this.state;
      if (state is! LoadedTerritoriesManagerState) return;

      if (event.reset) {
        state = state.copyWith(territories: {});
        emit(state);
      }

      // Before emitting anything — check
      if (isStale()) return;

      state = state.copyWith(
        territoriesItemsSearchText: event.searchText,
        isLoadingTerritories: event.reset || (event.parent == null && state.territories.isEmpty),
      );
      emit(state);

      final key = event.parent ?? TerritoryListItemModel.root();
      final territoriesRecord = state.getTerritoriesRecord(parent: key);

      if (territoriesRecord.$1 != LoadingState.idle) return;

      final territories = Map<TerritoryListItemModel, (LoadingState, List<TerritoryListItemModel>)>.from(
        state.territories,
      );
      final isFirstPage = territoriesRecord.$2.isEmpty;

      territories[key] = (
        isFirstPage ? LoadingState.loadingFirstPage : LoadingState.loadingNextPage,
        territoriesRecord.$2,
      );
      emit(state.copyWith(territories: territories));

      // network call
      final result = await _territoriesRepository.getTerritories(
        config: GetTerritoriesConfig.firstPage(
          territoryModel: event.model,
          parent: event.parent,
          searchText: event.searchText,
          sortOrder: state.sortOrder,
          sortField: state.sortField,
        ),
      );

      // After await — check again
      if (isStale()) return;

      state = this.state;
      if (state is! LoadedTerritoriesManagerState) return;

      final updatedRecord = state.getTerritoriesRecord(parent: key);
      final updatedTerritories = Map<TerritoryListItemModel, (LoadingState, List<TerritoryListItemModel>)>.from(
        state.territories,
      );

      updatedTerritories[key] = (
        result.length < GetTerritoriesConfig.pageSize ? LoadingState.loaded : LoadingState.idle,
        [...updatedRecord.$2, ...result],
      );

      emit(state.copyWith(territories: updatedTerritories, isLoadingTerritories: false));
    });
  }

  Future<void> _onUpdateTerritoriesSearchActiveEvent(
    UpdateTerritoriesSearchActiveEvent event,
    Emitter<TerritoriesManagerState> emit,
  ) async {
    final state = this.state;

    if (state is LoadedTerritoriesManagerState) {
      emit(state.copyWith(isTerritoriesSearchActive: event.value));
    }
  }

  Future<void> _onUpdateTerritoryModelsSearchActiveEvent(
    UpdateTerritoryModelsSearchActiveEvent event,
    Emitter<TerritoriesManagerState> emit,
  ) async {
    final state = this.state;

    if (state is LoadedTerritoriesManagerState) {
      emit(state.copyWith(isTerritoryModelsSearchActive: event.value));
    }
  }
}
