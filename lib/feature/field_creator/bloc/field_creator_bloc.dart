import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/bloc/base_bloc.dart';
import 'package:platform_admin/domain/model/display_format.dart';
import 'package:platform_admin/domain/model/field.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/domain/model/field_permission.dart';
import 'package:platform_admin/domain/model/field_type.dart';
import 'package:platform_admin/domain/model/picklist.dart';
import 'package:platform_admin/domain/model/picklist_option.dart';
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
    on<FetchPicklistsEvent>(_onFetchPicklists);
    on<UpdatePicklistEvent>(_onUpdatePicklist);
    on<AddPicklistOptionEvent>(_onAddPicklistOption);
    on<RemovePicklistOptionEvent>(_onRemovePicklistOption);
    on<UpdateDisplayFormatEvent>(_onUpdateDisplayFormat);
    on<UpdateCurrencyCodeEvent>(_onUpdateCurrencyCode);
    on<UpdatePrecisionEvent>(_onUpdatePrecision);
    on<UpdateScaleEvent>(_onUpdateScale);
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
    final fieldConfiguration = state.step.fieldConfiguration;

    final label = fieldConfiguration?.label ?? '';
    final description = fieldConfiguration?.description ?? '';
    final required = fieldConfiguration?.required ?? false;
    final permissions = fieldConfiguration?.permissions ?? <String, FieldPermission>{};

    final updatedFieldConfiguration = FieldConfiguration.fromFieldType(
      event.fieldType,
    ).copyWith(description: description, label: label, required: required, permissions: permissions);

    emit(state.copyWith(step: FieldCreatorStep.configureSelectedField(fieldConfiguration: updatedFieldConfiguration)));

    if (event.fieldType == FieldType.reference) {
      add(const FieldCreatorEvent.fetchTargetObjects());
    } else if (event.fieldType == FieldType.singleSelect || event.fieldType == FieldType.multiSelect) {
      add(const FieldCreatorEvent.fetchPicklists());
    }
  }

  void _onEditFieldConfiguration(EditFieldConfigurationEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    final configuration = currentStep.fieldConfiguration;
    if (configuration == null) return;

    emit(state.copyWith(step: FieldCreatorStep.configureSelectedField(fieldConfiguration: configuration)));
  }

  void _onEditSelectedField(EditSelectedFieldEvent event, Emitter<FieldCreatorState> emit) {
    final fieldConfiguration = state.step.fieldConfiguration;
    emit(state.copyWith(step: FieldCreatorStep.selectField(fieldConfiguration: fieldConfiguration)));
  }

  void _onUpdateLabel(UpdateLabelEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final fieldConfiguration = currentStep.fieldConfiguration;

    final errors = <Field, bool>{...fieldConfiguration.errors, Field.label: event.label.isEmpty};

    emit(
      state.copyWith(
        step: currentStep.copyWith(
          fieldConfiguration: fieldConfiguration.copyWith(label: event.label, errors: errors),
        ),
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
    final maxLength = int.tryParse(event.maxLength) ?? 0;
    final errors = <Field, bool>{...fieldConfiguration.errors, Field.maxLength: maxLength <= 0};

    final updatedFieldConfiguration = switch (fieldConfiguration) {
      PlainTextFieldConfiguration() => fieldConfiguration.copyWith(maxLength: maxLength, errors: errors),
      TextAreaFieldConfiguration() => fieldConfiguration.copyWith(maxLength: maxLength, errors: errors),
      _ => fieldConfiguration,
    };

    emit(state.copyWith(step: currentStep.copyWith(fieldConfiguration: updatedFieldConfiguration)));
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

    final permissions = <String, FieldPermission>{};
    for (final permission in state.permissions) {
      permissions[permission.id] =
          currentStep.fieldConfiguration.permissions[permission.id] ?? FieldPermission.fromPermissionSet(permission);
    }

    final fieldConfiguration = currentStep.fieldConfiguration.copyWith(permissions: permissions);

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

  void _onFetchPicklists(FetchPicklistsEvent event, Emitter<FieldCreatorState> emit) {
    bool isSingleOrMultiSelectConfiguration() {
      final currentStep = state.step;
      if (currentStep is! ConfigureSelectedField) return false;

      final fieldConfiguration = currentStep.fieldConfiguration;
      return fieldConfiguration is SingleSelectFieldConfiguration ||
          fieldConfiguration is MultiSelectFieldConfiguration;
    }

    executeLogic(() async {
      if (!isSingleOrMultiSelectConfiguration()) return;

      final picklists = [
        const Picklist(
          id: '1',
          name: 'Picklist 1',
          options: [
            PicklistOption(name: 'Option 1', apiValue: 'option_1'),
            PicklistOption(name: 'Option 2', apiValue: 'option_2'),
          ],
        ),
        const Picklist(
          id: '2',
          name: 'Picklist 2',
          options: [
            PicklistOption(name: 'Option 3', apiValue: 'option_3'),
            PicklistOption(name: 'Option 4', apiValue: 'option_4'),
          ],
        ),
      ];

      final currentStep = state.step;
      if (currentStep is! ConfigureSelectedField) return;

      final fieldConfiguration = switch (currentStep.fieldConfiguration) {
        final SingleSelectFieldConfiguration config => config.copyWith(values: picklists),
        final MultiSelectFieldConfiguration config => config.copyWith(values: picklists),
        _ => currentStep.fieldConfiguration,
      };

      emit(state.copyWith(step: currentStep.copyWith(fieldConfiguration: fieldConfiguration)));
    });
  }

  void _onUpdatePicklist(UpdatePicklistEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final fieldConfiguration = switch (currentStep.fieldConfiguration) {
      final SingleSelectFieldConfiguration config => config.copyWith(
        picklist: event.picklist ?? Picklist.empty(),
        restrictToList: event.picklist == null || (event.picklist?.id.isEmpty ?? false),
      ),
      final MultiSelectFieldConfiguration config => config.copyWith(
        picklist: event.picklist ?? Picklist.empty(),
        restrictToList: event.picklist == null || (event.picklist?.id.isEmpty ?? false),
      ),
      _ => currentStep.fieldConfiguration,
    };

    emit(state.copyWith(step: currentStep.copyWith(fieldConfiguration: fieldConfiguration)));
  }

  void _onAddPicklistOption(AddPicklistOptionEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final fieldConfiguration = switch (currentStep.fieldConfiguration) {
      final SingleSelectFieldConfiguration config => config.copyWith(
        picklist: config.picklist.copyWith(
          options: [
            ...config.picklist.options,
            PicklistOption(name: event.option, apiValue: event.option),
          ],
        ),
      ),
      final MultiSelectFieldConfiguration config => config.copyWith(
        picklist: config.picklist.copyWith(
          options: [
            ...config.picklist.options,
            PicklistOption(name: event.option, apiValue: event.option),
          ],
        ),
      ),
      _ => currentStep.fieldConfiguration,
    };

    emit(state.copyWith(step: currentStep.copyWith(fieldConfiguration: fieldConfiguration)));
  }

  void _onRemovePicklistOption(RemovePicklistOptionEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final fieldConfiguration = switch (currentStep.fieldConfiguration) {
      final SingleSelectFieldConfiguration config => config.copyWith(
        picklist: config.picklist.copyWith(
          options: [...config.picklist.options.where((option) => option != event.option)],
        ),
      ),
      final MultiSelectFieldConfiguration config => config.copyWith(
        picklist: config.picklist.copyWith(
          options: [...config.picklist.options.where((option) => option != event.option)],
        ),
      ),
      _ => currentStep.fieldConfiguration,
    };

    emit(state.copyWith(step: currentStep.copyWith(fieldConfiguration: fieldConfiguration)));
  }

  void _onUpdateDisplayFormat(UpdateDisplayFormatEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final fieldConfiguration = switch (currentStep.fieldConfiguration) {
      final DecimalFieldConfiguration config => config.copyWith(displayFormat: event.displayFormat),
      _ => currentStep.fieldConfiguration,
    };

    emit(state.copyWith(step: currentStep.copyWith(fieldConfiguration: fieldConfiguration)));
  }

  void _onUpdateCurrencyCode(UpdateCurrencyCodeEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final fieldConfiguration = switch (currentStep.fieldConfiguration) {
      final DecimalFieldConfiguration config => config.copyWith(
        displayFormat: DisplayFormat.currency(
          currencyCode: event.currencyCode,
          precision: config.displayFormat.precision,
          scale: config.displayFormat.scale,
        ),
      ),
      _ => currentStep.fieldConfiguration,
    };

    emit(state.copyWith(step: currentStep.copyWith(fieldConfiguration: fieldConfiguration)));
  }

  void _onUpdatePrecision(UpdatePrecisionEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final precision = int.tryParse(event.precision);

    if (precision == null) {
      emit(
        state.copyWith(
          step: currentStep.copyWith(
            fieldConfiguration: currentStep.fieldConfiguration.copyWith(
              errors: {...currentStep.fieldConfiguration.errors, Field.precision: true},
            ),
          ),
        ),
      );
    } else {
      final fieldConfiguration = switch (currentStep.fieldConfiguration) {
        final DecimalFieldConfiguration config => config.copyWith(
          displayFormat: config.displayFormat.copyWith(precision: precision),
          errors: {...config.errors, Field.precision: false},
        ),
        _ => currentStep.fieldConfiguration,
      };

      emit(state.copyWith(step: currentStep.copyWith(fieldConfiguration: fieldConfiguration)));
    }
  }

  void _onUpdateScale(UpdateScaleEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final scale = int.tryParse(event.scale);

    if (scale == null) {
      emit(
        state.copyWith(
          step: currentStep.copyWith(
            fieldConfiguration: currentStep.fieldConfiguration.copyWith(
              errors: {...currentStep.fieldConfiguration.errors, Field.scale: true},
            ),
          ),
        ),
      );
    } else {
      final fieldConfiguration = switch (currentStep.fieldConfiguration) {
        final DecimalFieldConfiguration config => config.copyWith(
          displayFormat: config.displayFormat.copyWith(scale: scale),
          errors: {...config.errors, Field.scale: false},
        ),
        _ => currentStep.fieldConfiguration,
      };

      emit(state.copyWith(step: currentStep.copyWith(fieldConfiguration: fieldConfiguration)));
    }
  }
}
