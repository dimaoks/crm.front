import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/domain/model/field_subtype.dart';
import 'package:platform_admin/domain/model/permission_set.dart';
import 'package:platform_admin/domain/model/sort_order.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_step.dart';

part 'field_creator_state.freezed.dart';

@freezed
abstract class FieldCreatorState with _$FieldCreatorState {
  const factory FieldCreatorState({
    @Default(FieldSubtype.values) List<FieldSubtype> fieldTypes,
    @Default(FieldCreatorStep.selectField()) FieldCreatorStep step,
    @Default(<PermissionSet>[]) List<PermissionSet> permissions,
    @Default(<PermissionSet>[]) List<PermissionSet> filteredPermissions,
    @Default(SortOrder.ascending) SortOrder sortOrder,
    @Default(false) bool fetchingData,
    bool? showOnlyPermissionWithReadAccess,
    bool? showOnlyPermissionWithWriteAccess,
    String? searchQuery,
  }) = _FieldCreatorState;
}
