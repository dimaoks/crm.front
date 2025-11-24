import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/field_metadata.dart';
import 'package:platform_admin/domain/model/modification_decorator.dart';
import 'package:platform_admin/domain/model/object_metadata.dart';
import 'package:platform_admin/feature/object/bloc/object_settings_keys.dart';
import 'package:platform_admin/feature/object/data/object_menu_item.dart';

part 'object_state.freezed.dart';

@freezed
sealed class ObjectState with _$ObjectState {
  const factory ObjectState.loading() = LoadingObjectState;

  const factory ObjectState.loaded({
    required ModificationDecorator<ObjectMetadata, ObjectSettingsKeys, bool> object,
    @Default(ObjectMenuItem.field) ObjectMenuItem selectedMenuItem,
    @Default({...ObjectMenuItem.values}) Set<ObjectMenuItem> allowedMenuItems,
    FieldMetadata? selectedField,
  }) = LoadedObjectState;

  const factory ObjectState.error(String message) = ErrorObjectState;
}
