import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/bloc/base_bloc.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/domain/model/field_permission.dart';
import 'package:platform_admin/domain/model/field_type.dart';
import 'package:platform_admin/domain/repository/permission_repository.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_state.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_step.dart';

final class FieldCreatorBloc extends BaseBloc<FieldCreatorEvent, FieldCreatorState> {
  FieldCreatorBloc({required PermissionRepository permissionRepository})
    : _permissionRepository = permissionRepository,
      super(const FieldCreatorState()) {
    on<FetchFieldCreatorEvent>(_onFetchFieldCreator);
    on<SelectFieldTypeEvent>(_onSelectFieldType);
    on<CancelFieldCreatorEvent>(_onCancelFieldCreator);
    on<UpdateLabelEvent>(_onUpdateLabel);
    on<UpdateDescriptionEvent>(_onUpdateDescription);
    on<ToggleFieldRequiredEvent>(_onToggleFieldRequired);
    on<ToggleUniqueEvent>(_onToggleUnique);
    on<UpdateMaxLengthEvent>(_onUpdateMaxLength);
    on<GoToSecurityEvent>(_onGoToSecurity);
    on<ToggleReadPermissionEvent>(_onToggleReadPermission);
    on<ToggleWritePermissionEvent>(_onToggleWritePermission);
    on<SaveFieldConfigurationEvent>(_onSaveFieldConfiguration);
  }

  final PermissionRepository _permissionRepository;

  Future<void> _onFetchFieldCreator(FetchFieldCreatorEvent event, Emitter<FieldCreatorState> emit) async {
    executeLogic(() async {
      final permissionSets = await _permissionRepository.getPermissionSets();
      emit(state.copyWith(permissions: permissionSets));
    });
  }

  void _onSelectFieldType(SelectFieldTypeEvent event, Emitter<FieldCreatorState> emit) {
    emit(
      state.copyWith(
        step: FieldCreatorStep.configureSelectedField(
          fieldConfiguration: switch (event.fieldType) {
            FieldType.plainText => FieldConfiguration.plainText(),
            FieldType.email => FieldConfiguration.email(),
            FieldType.phone => FieldConfiguration.phone(),
          },
        ),
      ),
    );
  }

  void _onCancelFieldCreator(CancelFieldCreatorEvent event, Emitter<FieldCreatorState> emit) {
    emit(
      state.copyWith(
        step: switch (state.step) {
          SelectField() => state.step,
          ConfigureSelectedField() => const FieldCreatorStep.selectField(),
          SetFieldLevelSecurity(:final fieldConfiguration) => FieldCreatorStep.configureSelectedField(
            fieldConfiguration: fieldConfiguration,
          ),
          PreviewFieldConfiguration() => const FieldCreatorStep.selectField(),
        },
      ),
    );
  }

  void _onUpdateLabel(UpdateLabelEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final fieldConfiguration = currentStep.fieldConfiguration;

    emit(
      state.copyWith(
        step: currentStep.copyWith(fieldConfiguration: fieldConfiguration.copyWith(label: event.label)),
      ),
    );
  }

  void _onUpdateDescription(UpdateDescriptionEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final fieldConfiguration = currentStep.fieldConfiguration;

    emit(
      state.copyWith(
        step: currentStep.copyWith(fieldConfiguration: fieldConfiguration.copyWith(description: event.description)),
      ),
    );
  }

  void _onToggleFieldRequired(ToggleFieldRequiredEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final fieldConfiguration = currentStep.fieldConfiguration;

    emit(
      state.copyWith(
        step: currentStep.copyWith(
          fieldConfiguration: fieldConfiguration.copyWith(required: !fieldConfiguration.required),
        ),
      ),
    );
  }

  void _onUpdateMaxLength(UpdateMaxLengthEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final fieldConfiguration = currentStep.fieldConfiguration;
    if (fieldConfiguration is! PlainTextFieldConfiguration) return;

    emit(
      state.copyWith(
        step: currentStep.copyWith(
          fieldConfiguration: fieldConfiguration.copyWith(maxLength: int.tryParse(event.maxLength) ?? 0),
        ),
      ),
    );
  }

  void _onToggleUnique(ToggleUniqueEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final fieldConfiguration = currentStep.fieldConfiguration;
    if (fieldConfiguration is! EmailFieldConfiguration) return;

    emit(
      state.copyWith(
        step: currentStep.copyWith(fieldConfiguration: fieldConfiguration.copyWith(unique: !fieldConfiguration.unique)),
      ),
    );
  }

  void _onGoToSecurity(GoToSecurityEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final fieldConfiguration = currentStep.fieldConfiguration.copyWith(
      permissions: {
        for (final permission in state.permissions)
          permission.id: FieldPermission(id: permission.id, read: false, write: false),
      },
    );

    emit(state.copyWith(step: FieldCreatorStep.setFieldLevelSecurity(fieldConfiguration: fieldConfiguration)));
  }

  void _onToggleReadPermission(ToggleReadPermissionEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! SetFieldLevelSecurity) return;

    final fieldConfiguration = currentStep.fieldConfiguration;
    final updatedPermissions = Map<String, FieldPermission>.from(fieldConfiguration.permissions);

    if (updatedPermissions.containsKey(event.permissionId)) {
      final permission = updatedPermissions[event.permissionId];
      if (permission == null) return;
      updatedPermissions[event.permissionId] = permission.copyWith(read: !permission.read);
    }

    emit(
      state.copyWith(
        step: currentStep.copyWith(fieldConfiguration: fieldConfiguration.copyWith(permissions: updatedPermissions)),
      ),
    );
  }

  void _onToggleWritePermission(ToggleWritePermissionEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! SetFieldLevelSecurity) return;

    final fieldConfiguration = currentStep.fieldConfiguration;
    final updatedPermissions = Map<String, FieldPermission>.from(fieldConfiguration.permissions);

    if (updatedPermissions.containsKey(event.permissionId)) {
      final permission = updatedPermissions[event.permissionId];
      if (permission == null) return;
      updatedPermissions[event.permissionId] = permission.copyWith(write: !permission.write);
    }

    emit(
      state.copyWith(
        step: currentStep.copyWith(fieldConfiguration: fieldConfiguration.copyWith(permissions: updatedPermissions)),
      ),
    );
  }

  void _onSaveFieldConfiguration(SaveFieldConfigurationEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! SetFieldLevelSecurity) return;

    final fieldConfiguration = currentStep.fieldConfiguration;

    emit(state.copyWith(step: FieldCreatorStep.preview(fieldConfiguration: fieldConfiguration)));
  }
}
