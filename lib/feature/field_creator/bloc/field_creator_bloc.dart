import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/bloc/base_bloc.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/domain/model/field_permission.dart';
import 'package:platform_admin/domain/model/field_type.dart';
import 'package:platform_admin/domain/repository/metadata_repository.dart';
import 'package:platform_admin/domain/repository/permission_repository.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_state.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_step.dart';

final class FieldCreatorBloc extends BaseBloc<FieldCreatorEvent, FieldCreatorState> {
  FieldCreatorBloc({required PermissionRepository permissionRepository, required MetadataRepository metadataRepository})
    : _permissionRepository = permissionRepository,
      _metadataRepository = metadataRepository,
      super(const FieldCreatorState()) {
    on<FetchFieldCreatorEvent>(_onFetchFieldCreator);
    on<SelectFieldTypeEvent>(_onSelectFieldType);
    on<EditFieldConfigurationEvent>(_onEditFieldConfiguration);
    on<EditSelectedFieldEvent>(_onEditSelectedField);
    on<UpdateLabelEvent>(_onUpdateLabel);
    on<UpdateDescriptionEvent>(_onUpdateDescription);
    on<ToggleFieldRequiredEvent>(_onToggleFieldRequired);
    on<ToggleDefaultValueEvent>(_onToggleDefaultValue);
    on<ToggleUniqueEvent>(_onToggleUnique);
    on<UpdateMaxLengthEvent>(_onUpdateMaxLength);
    on<UpdateMinValueEvent>(_onUpdateMinValue);
    on<GoToSecurityEvent>(_onGoToSecurity);
    on<ToggleReadPermissionEvent>(_onToggleReadPermission);
    on<ToggleWritePermissionEvent>(_onToggleWritePermission);
    on<FetchTargetObjectsEvent>(_onFetchTargetObjects);
    on<UpdateTargetObjectEvent>(_onUpdateTargetObject);
    on<UpdateOnDeleteActionEvent>(_onUpdateOnDeleteAction);
  }

  final PermissionRepository _permissionRepository;
  final MetadataRepository _metadataRepository;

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
            FieldType.url => FieldConfiguration.url(),
            FieldType.textArea => FieldConfiguration.textArea(),
            FieldType.richText => FieldConfiguration.richText(),
            FieldType.integer => FieldConfiguration.integer(),
            FieldType.boolean => FieldConfiguration.boolean(),
            FieldType.date => FieldConfiguration.date(),
            FieldType.dateTime => FieldConfiguration.dateTime(),
            FieldType.time => FieldConfiguration.time(),
            FieldType.reference => FieldConfiguration.reference(),
            FieldType.singleSelect => FieldConfiguration.singleSelect(),
            FieldType.multiSelect => FieldConfiguration.multiSelect(),
          },
        ),
      ),
    );

    if (event.fieldType == FieldType.reference) {
      add(FieldCreatorEvent.fetchTargetObjects());
    }
  }

  void _onEditFieldConfiguration(EditFieldConfigurationEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    final configuration = currentStep.fieldConfiguration;
    if (configuration == null) return;

    emit(state.copyWith(step: FieldCreatorStep.configureSelectedField(fieldConfiguration: configuration)));
  }

  void _onEditSelectedField(EditSelectedFieldEvent event, Emitter<FieldCreatorState> emit) {
    emit(state.copyWith(step: FieldCreatorStep.selectField()));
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

  void _onToggleDefaultValue(ToggleDefaultValueEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final fieldConfiguration = currentStep.fieldConfiguration;
    if (fieldConfiguration is! BooleanFieldConfiguration) return;

    emit(
      state.copyWith(
        step: currentStep.copyWith(
          fieldConfiguration: fieldConfiguration.copyWith(defaultValue: !fieldConfiguration.defaultValue),
        ),
      ),
    );
  }

  void _onUpdateMaxLength(UpdateMaxLengthEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final fieldConfiguration = currentStep.fieldConfiguration;
    if (fieldConfiguration is! PlainTextFieldConfiguration || fieldConfiguration is! TextAreaFieldConfiguration) return;

    emit(
      state.copyWith(
        step: currentStep.copyWith(
          fieldConfiguration: fieldConfiguration.copyWith(maxLength: int.tryParse(event.maxLength) ?? 0),
        ),
      ),
    );
  }

  void _onUpdateMinValue(UpdateMinValueEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final fieldConfiguration = currentStep.fieldConfiguration;
    if (fieldConfiguration is! IntegerFieldConfiguration) return;

    emit(
      state.copyWith(
        step: currentStep.copyWith(
          fieldConfiguration: fieldConfiguration.copyWith(minValue: int.tryParse(event.minValue) ?? 0),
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

      final read = !permission.read;

      updatedPermissions[event.permissionId] = permission.copyWith(read: read, write: read ? permission.read : false);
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

      final write = !permission.write;

      updatedPermissions[event.permissionId] = permission.copyWith(read: write ? true : permission.read, write: write);
    }

    emit(
      state.copyWith(
        step: currentStep.copyWith(fieldConfiguration: fieldConfiguration.copyWith(permissions: updatedPermissions)),
      ),
    );
  }

  void _onFetchTargetObjects(FetchTargetObjectsEvent event, Emitter<FieldCreatorState> emit) {
    bool isReferenceFieldConfiguration() {
      final currentStep = state.step;
      if (currentStep is! ConfigureSelectedField) return false;

      final fieldConfiguration = currentStep.fieldConfiguration;
      return fieldConfiguration is ReferenceFieldConfiguration;
    }

    executeLogic(() async {
      if (!isReferenceFieldConfiguration()) return;

      final targetObjects = await _metadataRepository.getObjects();

      final currentStep = state.step;
      if (currentStep is! ConfigureSelectedField) return;

      final fieldConfiguration = currentStep.fieldConfiguration;
      if (fieldConfiguration is! ReferenceFieldConfiguration) return;

      emit(
        state.copyWith(
          step: currentStep.copyWith(fieldConfiguration: fieldConfiguration.copyWith(targetObjects: targetObjects)),
        ),
      );
    });
  }

  void _onUpdateTargetObject(UpdateTargetObjectEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final fieldConfiguration = currentStep.fieldConfiguration;
    if (fieldConfiguration is! ReferenceFieldConfiguration) return;

    emit(
      state.copyWith(
        step: currentStep.copyWith(fieldConfiguration: fieldConfiguration.copyWith(targetObject: event.targetObject)),
      ),
    );
  }

  void _onUpdateOnDeleteAction(UpdateOnDeleteActionEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final fieldConfiguration = currentStep.fieldConfiguration;
    if (fieldConfiguration is! ReferenceFieldConfiguration) return;

    emit(
      state.copyWith(
        step: currentStep.copyWith(
          fieldConfiguration: fieldConfiguration.copyWith(onDeleteAction: event.onDeleteAction),
        ),
      ),
    );
  }
}
