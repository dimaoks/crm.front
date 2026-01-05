import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/modification_decorator.dart';
import 'package:platform_admin/feature/territory_model_creator/bloc/territory_model_keys.dart';
import 'package:platform_admin/feature/territory_model_creator/data/edit_territory_model.dart';

part 'territory_model_creator_state.freezed.dart';

@freezed
sealed class TerritoryModelCreatorState with _$TerritoryModelCreatorState {
  const factory TerritoryModelCreatorState({
    required ModificationDecorator<EditTerritoryModel, TerritoryModelKeys, bool> territoryModel,
  }) = _TerritoryModelCreatorState;

  static final minDate = DateTime(1900);
  static final maxDate = DateTime(2100);
}

extension TerritoryModelCreatorStateExt on TerritoryModelCreatorState {
  bool get isSaveAvailable {
    final result = territoryModel.map(
      notEdited: (state) => false,
      edited: (state) => state.valid && state.value != state.modifiedValue,
      creating: (state) =>
          state.valid && state.value.name.isNotEmpty && state.value.dateStart != null && state.value.dateEnd != null,
    );

    return result;
  }
}
