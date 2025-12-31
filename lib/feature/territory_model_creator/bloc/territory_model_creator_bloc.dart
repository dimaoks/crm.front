import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/bloc/base_bloc.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';
import 'package:platform_admin/domain/repository/territories/territories_repository.dart';
import 'package:platform_admin/feature/territory_model_creator/bloc/territory_model_creator_event.dart';
import 'package:platform_admin/feature/territory_model_creator/bloc/territory_model_creator_state.dart';

final class TerritoryModelCreatorBloc extends BaseBloc<TerritoryModelCreatorEvent, TerritoryModelCreatorState> {
  TerritoryModelCreatorBloc({required TerritoriesRepository territoriesRepository, TerritoryModel? territory})
    : _territoriesRepository = territoriesRepository,
      super(TerritoryModelCreatorState(territory: territory)) {
    on<SaveEvent>(_onSaveEvent);
    on<UpdateNameEvent>(_onUpdateNameEvent);
    on<UpdateApiNameEvent>(_onUpdateApiNameEvent);
    on<UpdateStartDateEvent>(_onUpdateStartDateEvent);
    on<UpdateEndDateEvent>(_onUpdateEndDateEvent);
    on<UpdateIsActiveEvent>(_onUpdateIsActiveEvent);
  }

  final TerritoriesRepository _territoriesRepository;

  Future<void> _onSaveEvent(SaveEvent event, Emitter<TerritoryModelCreatorState> emit) async {
    // TODO: implement save logic
  }

  void _onUpdateNameEvent(UpdateNameEvent event, Emitter<TerritoryModelCreatorState> emit) {
    emit(state.copyWith(name: event.value));
  }

  void _onUpdateApiNameEvent(UpdateApiNameEvent event, Emitter<TerritoryModelCreatorState> emit) {
    emit(state.copyWith(apiName: event.value));
  }

  void _onUpdateStartDateEvent(UpdateStartDateEvent event, Emitter<TerritoryModelCreatorState> emit) {
    emit(state.copyWith(startDate: event.value));
  }

  void _onUpdateEndDateEvent(UpdateEndDateEvent event, Emitter<TerritoryModelCreatorState> emit) {
    emit(state.copyWith(endDate: event.value));
  }

  void _onUpdateIsActiveEvent(UpdateIsActiveEvent event, Emitter<TerritoryModelCreatorState> emit) {
    emit(state.copyWith(isActive: event.value));
  }
}
