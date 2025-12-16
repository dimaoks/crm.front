import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/currency_code.dart';
import 'package:platform_admin/domain/model/display_format.dart';
import 'package:platform_admin/domain/model/field_metadata.dart';
import 'package:platform_admin/domain/model/field_subtype.dart';
import 'package:platform_admin/domain/model/object_metadata.dart';
import 'package:platform_admin/domain/model/picklist.dart';
import 'package:platform_admin/domain/model/picklist_option.dart';
import 'package:platform_admin/domain/model/reference_type_policy.dart';
import 'package:platform_admin/domain/model/sort_order.dart';

part 'field_creator_event.freezed.dart';

@freezed
sealed class FieldCreatorEvent with _$FieldCreatorEvent {
  const factory FieldCreatorEvent.fetch() = FetchFieldCreatorEvent;

  const factory FieldCreatorEvent.edit({required FieldMetadata field}) = EditFieldCreatorEvent;

  const factory FieldCreatorEvent.selectFieldType({required FieldSubtype fieldType}) = SelectFieldTypeEvent;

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

  const factory FieldCreatorEvent.updateReferencePolicy({required ReferenceTypePolicy policy}) =
      UpdateReferencePolicyEvent;

  const factory FieldCreatorEvent.fetchPicklists() = FetchPicklistsEvent;

  const factory FieldCreatorEvent.updatePicklist({required Picklist? picklist}) = UpdatePicklistEvent;

  const factory FieldCreatorEvent.addPicklistOption({required String option}) = AddPicklistOptionEvent;

  const factory FieldCreatorEvent.removePicklistOption({required PicklistOption option}) = RemovePicklistOptionEvent;

  const factory FieldCreatorEvent.updateDisplayFormat({required DisplayFormat displayFormat}) =
      UpdateDisplayFormatEvent;

  const factory FieldCreatorEvent.updateCurrencyCode({required CurrencyCode currencyCode}) = UpdateCurrencyCodeEvent;

  const factory FieldCreatorEvent.updatePrecision({required String precision}) = UpdatePrecisionEvent;

  const factory FieldCreatorEvent.updateScale({required String scale}) = UpdateScaleEvent;

  const factory FieldCreatorEvent.searchPermissionSets(String query) = SearchPermissionSetsEvent;

  const factory FieldCreatorEvent.changedSortOrderPermissionSets(SortOrder sortOrder) =
      ChangedSortOrderPermissionSetsEvent;

  const factory FieldCreatorEvent.toggleAllReadPermissions(bool value) = ToggleAllReadPermissionsEvent;

  const factory FieldCreatorEvent.toggleAllWritePermissions(bool value) = ToggleAllWritePermissionsEvent;

  const factory FieldCreatorEvent.showOnlyPermissionWithReadAccess(bool? value) = ShowOnlyPermissionWithReadAccessEvent;

  const factory FieldCreatorEvent.showOnlyPermissionWithWriteAccess(bool? value) =
      ShowOnlyPermissionWithWriteAccessEvent;

  const factory FieldCreatorEvent.refreshFilteredPermissions() = RefreshFilteredPermissionsEvent;

  const factory FieldCreatorEvent.updateIsLabel({required bool isLabel}) = UpdateIsLabelEvent;
}
