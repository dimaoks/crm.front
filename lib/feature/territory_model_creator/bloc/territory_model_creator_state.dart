import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';

part 'territory_model_creator_state.freezed.dart';

@freezed
sealed class TerritoryModelCreatorState with _$TerritoryModelCreatorState {
  const factory TerritoryModelCreatorState({
    TerritoryModel? territory,
    String? name,
    String? apiName,
    DateTime? startDate,
    DateTime? endDate,
    @Default(false) bool isActive,
  }) = _TerritoryModelCreatorState;
}
