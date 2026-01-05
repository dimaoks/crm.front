import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/territories/territory_model_status.dart';

part 'territory_model_creator_event.freezed.dart';

@freezed
sealed class TerritoryModelCreatorEvent with _$TerritoryModelCreatorEvent {
  const factory TerritoryModelCreatorEvent.create() = CreateEvent;

  const factory TerritoryModelCreatorEvent.update() = UpdateEvent;

  const factory TerritoryModelCreatorEvent.updateName(String value) = UpdateNameEvent;

  const factory TerritoryModelCreatorEvent.updateApiName(String value) = UpdateApiNameEvent;

  const factory TerritoryModelCreatorEvent.updateStartDate(DateTime? value) = UpdateStartDateEvent;

  const factory TerritoryModelCreatorEvent.updateEndDate(DateTime? value) = UpdateEndDateEvent;

  const factory TerritoryModelCreatorEvent.updateStatus(TerritoryModelStatus value) = UpdateStatusEvent;
}
