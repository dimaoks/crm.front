import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/deploy_action.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/domain/model/field_metadata.dart';
import 'package:platform_admin/feature/object/data/object_menu_item.dart';

part 'object_event.freezed.dart';

@freezed
sealed class ObjectEvent with _$ObjectEvent {
  const factory ObjectEvent.fetch({required String? objectApiName}) = FetchObjectEvent;

  const factory ObjectEvent.selectMenuItem({required ObjectMenuItem menuItem}) = SelectMenuItemEvent;

  const factory ObjectEvent.selectField({required FieldMetadata field}) = SelectFieldEvent;

  const factory ObjectEvent.deleteField({required FieldMetadata field}) = DeleteFieldEvent;

  const factory ObjectEvent.deployField({required FieldConfiguration field, required DeployAction action}) =
      DeployFieldEvent;

  const factory ObjectEvent.updateLabel({required String label}) = UpdateLabelEvent;

  const factory ObjectEvent.updateDescription({required String description}) = UpdateDescriptionEvent;

  const factory ObjectEvent.cancelSettingsChanges() = CancelSettingsChangesEvent;

  const factory ObjectEvent.saveSettings() = SaveSettingsEvent;

  const factory ObjectEvent.createObject() = CreateObjectEvent;
}
