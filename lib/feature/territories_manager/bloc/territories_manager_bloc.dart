import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/bloc/base_bloc.dart';
import 'package:platform_admin/domain/repository/territories_repository.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_event.dart';
import 'package:platform_admin/feature/territories_manager/bloc/territories_manager_state.dart';

final class TerritoriesManagerBloc extends BaseBloc<TerritoriesManagerEvent, TerritoriesManagerState> {
  TerritoriesManagerBloc({required TerritoriesRepository territoriesRepository})
    : _territoriesRepository = territoriesRepository,
      super(const TerritoriesManagerState.loading()) {
    on<FetchTerritoriesEvent>(_onFetchTerritoriesManager);
    on<SelectTerritoryModelEvent>(_onSelectTerritoryModelEvent);
  }

  final TerritoriesRepository _territoriesRepository;

  Future<void> _onFetchTerritoriesManager(FetchTerritoriesEvent event, Emitter<TerritoriesManagerState> emit) async {
    await executeLogic(() async {
      final territories = await _territoriesRepository.getTerritories();
      emit(TerritoriesManagerState.loaded(territories: territories, selectedTerritory: territories.firstOrNull));
    }, onError: (error, exception, stackTrace) => emit(TerritoriesManagerState.error(error.toString())));
  }

  Future<void> _onSelectTerritoryModelEvent(
    SelectTerritoryModelEvent event,
    Emitter<TerritoriesManagerState> emit,
  ) async {
    final state = this.state;

    if (state is LoadedTerritoriesManagerState) {
      emit(state.copyWith(selectedTerritory: event.model));
    }
  }
}
