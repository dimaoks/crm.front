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

  final TerritoriesRepository _territoriesRepository;
  int _territoriesEpoch = 0;

  Future<void> _onUpdateSortFieldEvent(UpdateSortFieldEvent event, Emitter<TerritoriesManagerState> emit) async {
    final state = this.state;
    if (state is! LoadedTerritoriesManagerState) return;

    emit(state.copyWith(sortField: event.value));

    final selectedTerritory = state.selectedTerritory;
    if (selectedTerritory != null) {
      add(LoadTerritoriesEvent(model: selectedTerritory, parent: null, reset: true));
    }
  }

  Future<void> _onUpdateSortOrderEvent(UpdateSortOrderEvent event, Emitter<TerritoriesManagerState> emit) async {
    final state = this.state;
    if (state is! LoadedTerritoriesManagerState) return;

    emit(state.copyWith(sortOrder: event.value));

    final selectedTerritory = state.selectedTerritory;
    if (selectedTerritory != null) {
      add(LoadTerritoriesEvent(model: selectedTerritory, parent: null, reset: true));
    }
  }

  Future<void> _onLoadTerritoryModelsEvent(
    LoadTerritoryModelsEvent event,
    Emitter<TerritoriesManagerState> emit,
  ) async {
    await executeLogic(() async {
      final currentState = state;

      if (!_shouldLoadTerritoryModels(currentState, event)) {
        return;
      }

      if (currentState is LoadedTerritoriesManagerState) {
        if (_isDuplicateSearchRequest(currentState, event)) {
          return;
        }

        emit(_emitLoadingState(currentState, event));
      }

      final territories = await _fetchTerritoryModels(currentState, event);

      final updatedState = state;
      if (updatedState is LoadedTerritoriesManagerState) {
        _handleLoadedModels(updatedState, territories, event, emit);
      } else {
        _handleInitialModels(territories, emit);
      }
    }, onError: (error, exception, stackTrace) => emit(TerritoriesManagerState.error(error.toString())));
  }

  bool _shouldLoadTerritoryModels(TerritoriesManagerState state, LoadTerritoryModelsEvent event) =>
      event.reset || state is! LoadedTerritoriesManagerState || !state.isTerritoryModelsLastPage;

  bool _isDuplicateSearchRequest(LoadedTerritoriesManagerState state, LoadTerritoryModelsEvent event) =>
      event.reset && (event.searchText ?? '') == (state.territoryModelsSearchText ?? '');

  LoadedTerritoriesManagerState _emitLoadingState(
    LoadedTerritoriesManagerState state,
    LoadTerritoryModelsEvent event,
  ) => state.copyWith(
    isLoadingTerritoryModels: true,
    territoryModelsSearchText: event.searchText,
    territoryModels: event.reset ? [] : state.territoryModels,
  );

  Future<List<TerritoryModel>> _fetchTerritoryModels(
    TerritoriesManagerState state,
    LoadTerritoryModelsEvent event,
  ) async {
    final loadFirstPage = _shouldLoadFirstPage(state, event);

    if (loadFirstPage) {
      return _territoriesRepository.getTerritoryModels(
        config: GetTerritoryModelsConfig.firstPage(searchText: event.searchText),
      );
    }

    final loadedState = state as LoadedTerritoriesManagerState;
    final lastModel = loadedState.territoryModels.firstOrNull;

    if (lastModel == null) {
      return _territoriesRepository.getTerritoryModels(
        config: GetTerritoryModelsConfig.firstPage(searchText: event.searchText),
      );
    }

    return _territoriesRepository.getTerritoryModels(
      config: GetTerritoryModelsConfig.nextPagePage(searchText: event.searchText, apiName: lastModel.apiName),
    );
  }

  bool _shouldLoadFirstPage(TerritoriesManagerState state, LoadTerritoryModelsEvent event) =>
      event.reset || state is! LoadedTerritoriesManagerState || state.territoryModels.isEmpty;

  void _handleLoadedModels(
    LoadedTerritoriesManagerState state,
    List<TerritoryModel> territories,
    LoadTerritoryModelsEvent event,
    Emitter<TerritoriesManagerState> emit,
  ) {
    final loadFirstPage = _shouldLoadFirstPage(state, event);
    final updatedTerritories = loadFirstPage ? territories : [...state.territoryModels, ...territories];

    final isLastPage = territories.length < GetTerritoryModelsConfig.pageSize;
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
  }

  void _handleInitialModels(List<TerritoryModel> territories, Emitter<TerritoriesManagerState> emit) {
    final isLastPage = territories.length < GetTerritoryModelsConfig.pageSize;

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

    if (territories.isNotEmpty) {
      add(LoadTerritoriesEvent(model: territories.first, parent: null, reset: true));
    }
  }

  Future<void> _onSelectTerritoryModelEvent(
    SelectTerritoryModelEvent event,
    Emitter<TerritoriesManagerState> emit,
  ) async {
    final state = this.state;
    if (state is! LoadedTerritoriesManagerState) return;

    emit(state.copyWith(selectedTerritory: event.model, territories: {}));
    add(LoadTerritoriesEvent(model: event.model, parent: null, reset: true));
  }

  Future<void> _onLoadTerritoriesEvent(LoadTerritoriesEvent event, Emitter<TerritoriesManagerState> emit) async {
    final myEpoch = event.reset ? ++_territoriesEpoch : _territoriesEpoch;

    await executeLogic(() async {
      if (_isStaleRequest(myEpoch)) return;

      var currentState = state;
      if (currentState is! LoadedTerritoriesManagerState) return;

      if (event.reset) {
        currentState = currentState.copyWith(territories: {});
        emit(currentState);
      }

      if (_isStaleRequest(myEpoch)) return;

      currentState = _emitTerritoriesLoadingState(currentState, event);
      emit(currentState);

      final key = event.parent ?? TerritoryListItemModel.root();
      final territoriesRecord = currentState.getTerritoriesRecord(parent: key);

      if (territoriesRecord.$1 != LoadingState.idle) return;

      final updatedTerritories = _updateTerritoriesWithLoadingState(currentState.territories, key, territoriesRecord);
      emit(currentState.copyWith(territories: updatedTerritories));

      final result = await _fetchTerritories(event, currentState);

      if (_isStaleRequest(myEpoch)) return;

      _handleTerritoriesResult(result, key, emit);
    });
  }

  bool _isStaleRequest(int epoch) => epoch != _territoriesEpoch;

  LoadedTerritoriesManagerState _emitTerritoriesLoadingState(
    LoadedTerritoriesManagerState state,
    LoadTerritoriesEvent event,
  ) => state.copyWith(
    territoriesItemsSearchText: event.searchText,
    isLoadingTerritories: event.reset || (event.parent == null && state.territories.isEmpty),
  );

  Map<TerritoryListItemModel, (LoadingState, List<TerritoryListItemModel>)> _updateTerritoriesWithLoadingState(
    Map<TerritoryListItemModel, (LoadingState, List<TerritoryListItemModel>)> territories,
    TerritoryListItemModel key,
    (LoadingState, List<TerritoryListItemModel>) record,
  ) {
    final isFirstPage = record.$2.isEmpty;
    final loadingState = isFirstPage ? LoadingState.loadingFirstPage : LoadingState.loadingNextPage;

    return {...territories, key: (loadingState, record.$2)};
  }

  Future<List<TerritoryListItemModel>> _fetchTerritories(
    LoadTerritoriesEvent event,
    LoadedTerritoriesManagerState state,
  ) async => _territoriesRepository.getTerritories(
    config: GetTerritoriesConfig.firstPage(
      territoryModel: event.model,
      parent: event.parent,
      searchText: event.searchText,
      sortOrder: state.sortOrder,
      sortField: state.sortField,
    ),
  );

  void _handleTerritoriesResult(
    List<TerritoryListItemModel> result,
    TerritoryListItemModel key,
    Emitter<TerritoriesManagerState> emit,
  ) {
    final currentState = state;
    if (currentState is! LoadedTerritoriesManagerState) return;

    final record = currentState.getTerritoriesRecord(parent: key);
    final isLastPage = result.length < GetTerritoriesConfig.pageSize;
    final newLoadingState = isLastPage ? LoadingState.loaded : LoadingState.idle;

    final updatedTerritories = {
      ...currentState.territories,
      key: (newLoadingState, [...record.$2, ...result]),
    };

    emit(currentState.copyWith(territories: updatedTerritories, isLoadingTerritories: false));
  }

  Future<void> _onUpdateTerritoriesSearchActiveEvent(
    UpdateTerritoriesSearchActiveEvent event,
    Emitter<TerritoriesManagerState> emit,
  ) async {
    final state = this.state;
    if (state is! LoadedTerritoriesManagerState) return;

    emit(state.copyWith(isTerritoriesSearchActive: event.value));
  }

  Future<void> _onUpdateTerritoryModelsSearchActiveEvent(
    UpdateTerritoryModelsSearchActiveEvent event,
    Emitter<TerritoriesManagerState> emit,
  ) async {
    final state = this.state;
    if (state is! LoadedTerritoriesManagerState) return;

    emit(state.copyWith(isTerritoryModelsSearchActive: event.value));
  }
}
