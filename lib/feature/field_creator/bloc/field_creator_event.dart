import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/field_type.dart';
import 'package:platform_admin/domain/model/object_metadata.dart';
import 'package:platform_admin/domain/model/on_delete_action.dart';

part 'field_creator_event.freezed.dart';

@freezed
sealed class FieldCreatorEvent with _$FieldCreatorEvent {
  const factory FieldCreatorEvent.fetch() = FetchFieldCreatorEvent;

  const factory FieldCreatorEvent.selectFieldType({required FieldType fieldType}) = SelectFieldTypeEvent;

  const factory FieldCreatorEvent.editFieldConfiguration() = EditFieldConfigurationEvent;

  const factory FieldCreatorEvent.editSelectedField() = EditSelectedFieldEvent;

  const factory FieldCreatorEvent.goToSecurity() = GoToSecurityEvent;

  const factory FieldCreatorEvent.updateLabel({required String label}) = UpdateLabelEvent;

  const factory FieldCreatorEvent.updateDescription({required String description}) = UpdateDescriptionEvent;

  const factory FieldCreatorEvent.toggleFieldRequired() = ToggleFieldRequiredEvent;

  const factory FieldCreatorEvent.toggleDefaultValue() = ToggleDefaultValueEvent;

  const factory FieldCreatorEvent.toggleUnique() = ToggleUniqueEvent;

  const factory FieldCreatorEvent.updateMaxLength({required String maxLength}) = UpdateMaxLengthEvent;

  const factory FieldCreatorEvent.updateMinValue({required String minValue}) = UpdateMinValueEvent;

  const factory FieldCreatorEvent.toggleReadPermission(String permissionId) = ToggleReadPermissionEvent;

  const factory FieldCreatorEvent.toggleWritePermission(String permissionId) = ToggleWritePermissionEvent;

  const factory FieldCreatorEvent.fetchTargetObjects() = FetchTargetObjectsEvent;

  const factory FieldCreatorEvent.updateTargetObject({required ObjectMetadata targetObject}) = UpdateTargetObjectEvent;

  const factory FieldCreatorEvent.updateOnDeleteAction({required OnDeleteAction onDeleteAction}) =
      UpdateOnDeleteActionEvent;
}
