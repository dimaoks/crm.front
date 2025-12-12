import 'package:collection/collection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/bloc/base_bloc.dart';
import 'package:platform_admin/common/bloc/bloc_concurrency/debounce.dart';
import 'package:platform_admin/common/bloc/effect_mixin.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/utils/api_name_converter.dart';
import 'package:platform_admin/domain/model/display_format.dart';
import 'package:platform_admin/domain/model/field.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/domain/model/field_permission.dart';
import 'package:platform_admin/domain/model/field_subtype.dart';
import 'package:platform_admin/domain/model/object_metadata.dart';
import 'package:platform_admin/domain/model/picklist.dart';
import 'package:platform_admin/domain/model/picklist_option.dart';
import 'package:platform_admin/domain/model/sort_order.dart';
import 'package:platform_admin/domain/repository/metadata_repository.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_effect.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_event.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_state.dart';
import 'package:platform_admin/feature/field_creator/bloc/field_creator_step.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification.dart';
import 'package:uuid/uuid.dart';

final class FieldCreatorBloc extends BaseBloc<FieldCreatorEvent, FieldCreatorState>
    with EffectsMixin<FieldCreatorEffect, FieldCreatorState> {
  FieldCreatorBloc({required MetadataRepository metadataRepository})
    : _metadataRepository = metadataRepository,
      super(const FieldCreatorState()) {
    on<FetchFieldCreatorEvent>(_onFetchFieldCreator);
    on<EditFieldCreatorEvent>(_onEditFieldCreator);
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
    on<UpdateReferencePolicyEvent>(_onUpdateOnPolicy);
    on<FetchPicklistsEvent>(_onFetchPicklists);
    on<UpdatePicklistEvent>(_onUpdatePicklist);
    on<AddPicklistOptionEvent>(_onAddPicklistOption);
    on<RemovePicklistOptionEvent>(_onRemovePicklistOption);
    on<UpdateDisplayFormatEvent>(_onUpdateDisplayFormat);
    on<UpdateCurrencyCodeEvent>(_onUpdateCurrencyCode);
    on<UpdatePrecisionEvent>(_onUpdatePrecision);
    on<UpdateScaleEvent>(_onUpdateScale);
    on<SearchPermissionSetsEvent>(_onSearchPermissionSets, transformer: debounce(const Duration(milliseconds: 300)));
    on<ChangedSortOrderPermissionSetsEvent>(
      _onChangedSortOrderPermissionSets,
      transformer: debounce(const Duration(milliseconds: 300)),
    );
    on<ToggleAllReadPermissionsEvent>(_onToggleAllReadPermissions);
    on<ToggleAllWritePermissionsEvent>(_onToggleAllWritePermissions);
    on<ShowOnlyPermissionWithReadAccessEvent>(_onShowOnlyPermissionWithReadAccess);
    on<ShowOnlyPermissionWithWriteAccessEvent>(_onShowOnlyPermissionWithWriteAccess);
    on<RefreshFilteredPermissionsEvent>(
      _onRefreshFilteredPermissions,
      transformer: debounce(const Duration(milliseconds: 200)),
    );
    on<UpdateIsLabelEvent>(_onUpdateIsLabel);
  }

  final MetadataRepository _metadataRepository;

  Future<void> _onFetchFieldCreator(FetchFieldCreatorEvent event, Emitter<FieldCreatorState> emit) async {
    await executeLogic(() async {
      final permissionSets = await _metadataRepository.getPermissionSets();
      emit(state.copyWith(permissions: permissionSets, filteredPermissions: permissionSets));
    });
  }

  Future<void> _onEditFieldCreator(EditFieldCreatorEvent event, Emitter<FieldCreatorState> emit) async {
    emit(state.copyWith(fetchingData: true));

    await executeLogic(() async {
      final allObjects = await switch (event.field.subtype) {
        FieldSubtype.association || FieldSubtype.composition => _metadataRepository.getObjects(),
        _ => Future.value(<ObjectMetadata>[]),
      };

      final fieldConfiguration = FieldConfiguration.fromMetadata(event.field, allObjects: allObjects);
      if (fieldConfiguration == null) return;

      emit(
        state.copyWith(
          step: FieldCreatorStep.editSelectedField(
            fieldConfiguration: fieldConfiguration,
            originalFieldConfiguration: fieldConfiguration,
          ),
        ),
      );

      final permissionSets = await _metadataRepository.getPermissionSets();
      final permissions = <String, FieldPermission>{};
      for (final permission in permissionSets) {
        permissions[permission.id] =
            event.field.permissions.firstWhereOrNull((e) => e.id == permission.id) ??
            FieldPermission.fromPermissionSet(permission);
      }
      emit(
        state.copyWith(
          permissions: permissionSets,
          filteredPermissions: permissionSets,
          step: FieldCreatorStep.editSelectedField(
            fieldConfiguration: fieldConfiguration.copyWith(permissions: permissions),
            originalFieldConfiguration: fieldConfiguration,
          ),
        ),
      );
    });

    emit(state.copyWith(fetchingData: false));
  }

  void _onSelectFieldType(SelectFieldTypeEvent event, Emitter<FieldCreatorState> emit) {
    final fieldConfiguration = state.step.fieldConfiguration;

    final label = fieldConfiguration?.label ?? '';
    final description = fieldConfiguration?.description ?? '';
    final required = fieldConfiguration?.required ?? false;
    final permissions = fieldConfiguration?.permissions ?? <String, FieldPermission>{};

    final updatedFieldConfiguration = FieldConfiguration.fromFieldType(event.fieldType).copyWith(
      description: description,
      label: label,
      required: required,
      permissions: permissions,
      apiName: fieldConfiguration?.apiName ?? '',
    );

    emit(state.copyWith(step: FieldCreatorStep.configureSelectedField(fieldConfiguration: updatedFieldConfiguration)));

    if (event.fieldType == FieldSubtype.association || event.fieldType == FieldSubtype.composition) {
      add(const FieldCreatorEvent.fetchTargetObjects());
    } else if (event.fieldType == FieldSubtype.singleSelect || event.fieldType == FieldSubtype.multiSelect) {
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
    if (currentStep is! ConfigureSelectedField && currentStep is! EditSelectedField) return;

    final fieldConfiguration = currentStep.fieldConfiguration;
    if (fieldConfiguration == null) return;

    final errors = <Field, bool>{...fieldConfiguration.errors, Field.label: event.label.isEmpty};

    final apiName = currentStep is ConfigureSelectedField
        ? ApiNameConverter.labelToApiName(
            event.label,
            suffix:
                currentStep.fieldConfiguration is AssociationFieldConfiguration ||
                    currentStep.fieldConfiguration is CompositionFieldConfiguration
                ? '_id__c'
                : '__c',
          )
        : fieldConfiguration.apiName;

    emit(
      state.copyWith(
        step: currentStep.copyWith(
          fieldConfiguration: fieldConfiguration.copyWith(label: event.label, errors: errors, apiName: apiName),
        ),
      ),
    );
  }

  void _onUpdateDescription(UpdateDescriptionEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField && currentStep is! EditSelectedField) return;

    final fieldConfiguration = currentStep.fieldConfiguration;
    if (fieldConfiguration == null) return;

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
    final maxLength = int.tryParse(event.maxLength);
    final errors = <Field, bool>{
      ...fieldConfiguration.errors,
      if (fieldConfiguration.subtype == FieldSubtype.textArea) Field.maxLength: (maxLength ?? 0) <= 0,
    };

    final updatedFieldConfiguration = switch (fieldConfiguration) {
      PlainTextFieldConfiguration() => fieldConfiguration.copyWith(maxLength: maxLength, errors: errors),
      TextAreaFieldConfiguration() => fieldConfiguration.copyWith(maxLength: maxLength ?? 0, errors: errors),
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
    if (currentStep is! SetFieldLevelSecurity && currentStep is! EditSelectedField) return;

    final fieldConfiguration = currentStep.fieldConfiguration;
    if (fieldConfiguration == null) return;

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

    add(const FieldCreatorEvent.refreshFilteredPermissions());
  }

  void _onToggleWritePermission(ToggleWritePermissionEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! SetFieldLevelSecurity && currentStep is! EditSelectedField) return;

    final fieldConfiguration = currentStep.fieldConfiguration;
    if (fieldConfiguration == null) return;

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

    add(const FieldCreatorEvent.refreshFilteredPermissions());
  }

  Future<void> _onFetchTargetObjects(FetchTargetObjectsEvent event, Emitter<FieldCreatorState> emit) async {
    bool isReferenceFieldConfiguration() {
      final currentStep = state.step;
      if (currentStep is! ConfigureSelectedField) return false;

      final fieldConfiguration = currentStep.fieldConfiguration;
      return fieldConfiguration is AssociationFieldConfiguration || fieldConfiguration is CompositionFieldConfiguration;
    }

    await executeLogic(() async {
      if (!isReferenceFieldConfiguration()) return;

      final targetObjects = await _metadataRepository.getObjects();

      final currentStep = state.step;
      if (currentStep is! ConfigureSelectedField) return;

      final fieldConfiguration = switch (currentStep.fieldConfiguration) {
        final AssociationFieldConfiguration config => config.copyWith(targetObjects: targetObjects),
        final CompositionFieldConfiguration config => config.copyWith(targetObjects: targetObjects),
        _ => null,
      };

      if (fieldConfiguration == null) return;

      emit(state.copyWith(step: currentStep.copyWith(fieldConfiguration: fieldConfiguration)));
    });
  }

  void _onUpdateTargetObject(UpdateTargetObjectEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final fieldConfiguration = switch (currentStep.fieldConfiguration) {
      final AssociationFieldConfiguration config => config.copyWith(targetObject: event.targetObject),
      final CompositionFieldConfiguration config => config.copyWith(targetObject: event.targetObject),
      _ => null,
    };

    if (fieldConfiguration == null) return;

    emit(state.copyWith(step: currentStep.copyWith(fieldConfiguration: fieldConfiguration)));
  }

  void _onUpdateOnPolicy(UpdateReferencePolicyEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final fieldConfiguration = switch (currentStep.fieldConfiguration) {
      final AssociationFieldConfiguration config => config.copyWith(policy: event.policy),
      final CompositionFieldConfiguration config => config.copyWith(policy: event.policy),
      _ => null,
    };

    if (fieldConfiguration == null) return;

    emit(state.copyWith(step: currentStep.copyWith(fieldConfiguration: fieldConfiguration)));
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

      final picklists = <Picklist>[];

      final currentStep = state.step;
      if (currentStep is! ConfigureSelectedField) return;

      final fieldConfiguration = switch (currentStep.fieldConfiguration) {
        final SingleSelectFieldConfiguration config => config.copyWith(picklists: picklists),
        final MultiSelectFieldConfiguration config => config.copyWith(picklists: picklists),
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
    final currentStep = state.step.mapOrNull(configureSelectedField: (step) => step, editSelectedField: (step) => step);

    if (currentStep == null) return;

    final apiName = ApiNameConverter.labelToApiName(event.option);
    final config = currentStep.fieldConfiguration;

    if (config case SingleSelectFieldConfiguration(:final picklist)) {
      final options = picklist.options;

      final optionIsAlreadyExist = options.any((op) => op.apiValue == apiName);

      if (!optionIsAlreadyExist) {
        emit(
          state.copyWith(
            step: currentStep.copyWith(
              fieldConfiguration: config.copyWith(
                picklist: config.picklist.copyWith(
                  options: [
                    ...config.picklist.options,
                    PicklistOption(name: event.option, apiValue: apiName, isDefault: config.picklist.options.isEmpty),
                  ],
                ),
              ),
            ),
          ),
        );
      } else {
        addEffect(
          FieldCreatorEffect.showNotification(
            notification: AppNotification.warning(
              uuid: const Uuid().v4(),
              title: L10n.of('ADMIN_TOOL.PLATFORM.OPTION_ALREADY_EXISTS'),
            ),
          ),
        );
      }
    } else if (config case MultiSelectFieldConfiguration(:final picklist)) {
      final options = picklist.options;

      final optionIsAlreadyExist = options.any((op) => op.apiValue == apiName);

      if (!optionIsAlreadyExist) {
        emit(
          state.copyWith(
            step: currentStep.copyWith(
              fieldConfiguration: config.copyWith(
                picklist: config.picklist.copyWith(
                  options: [
                    ...config.picklist.options,
                    PicklistOption(name: event.option, apiValue: apiName, isDefault: false),
                  ],
                ),
              ),
            ),
          ),
        );
      } else {
        addEffect(
          FieldCreatorEffect.showNotification(
            notification: AppNotification.warning(
              uuid: const Uuid().v4(),
              title: L10n.of('ADMIN_TOOL.PLATFORM.OPTION_ALREADY_EXISTS'),
            ),
          ),
        );
      }
    }
  }

  void _onRemovePicklistOption(RemovePicklistOptionEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step.mapOrNull(
      configureSelectedField: (value) => value,
      editSelectedField: (value) => value,
    );

    if (currentStep == null) return;

    final fieldConfiguration = switch (currentStep.fieldConfiguration) {
      final SingleSelectFieldConfiguration config => config.copyWith(
        picklist: config.picklist.copyWith(
          options: [...config.picklist.options.where((option) => option.apiValue != event.option.apiValue)],
        ),
      ),
      final MultiSelectFieldConfiguration config => config.copyWith(
        picklist: config.picklist.copyWith(
          options: [...config.picklist.options.where((option) => option.apiValue != event.option.apiValue)],
        ),
      ),
      _ => currentStep.fieldConfiguration,
    };

    if (fieldConfiguration == null) return;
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
        errors: config.errors,
      ),
      _ => currentStep.fieldConfiguration,
    };

    emit(state.copyWith(step: currentStep.copyWith(fieldConfiguration: fieldConfiguration)));
  }

  void _onUpdatePrecision(UpdatePrecisionEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final precision = int.tryParse(event.precision) ?? -2;

    final fieldConfiguration = switch (currentStep.fieldConfiguration) {
      final DecimalFieldConfiguration config => config.copyWith(
        displayFormat: config.displayFormat.copyWith(precision: precision),
        errors: {...config.errors, Field.precision: precision < 0, Field.scale: precision < config.displayFormat.scale},
      ),
      _ => currentStep.fieldConfiguration,
    };

    emit(state.copyWith(step: currentStep.copyWith(fieldConfiguration: fieldConfiguration)));
  }

  void _onUpdateScale(UpdateScaleEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField) return;

    final scale = int.tryParse(event.scale) ?? -1;

    final fieldConfiguration = switch (currentStep.fieldConfiguration) {
      final DecimalFieldConfiguration config => config.copyWith(
        displayFormat: config.displayFormat.copyWith(scale: scale),
        errors: {...config.errors, Field.scale: scale >= 0},
      ),
      _ => currentStep.fieldConfiguration,
    };

    emit(state.copyWith(step: currentStep.copyWith(fieldConfiguration: fieldConfiguration)));
  }

  void _onSearchPermissionSets(SearchPermissionSetsEvent event, Emitter<FieldCreatorState> emit) {
    emit(state.copyWith(searchQuery: event.query));

    add(const FieldCreatorEvent.refreshFilteredPermissions());
  }

  void _onChangedSortOrderPermissionSets(ChangedSortOrderPermissionSetsEvent event, Emitter<FieldCreatorState> emit) {
    emit(state.copyWith(sortOrder: event.sortOrder));

    add(const FieldCreatorEvent.refreshFilteredPermissions());
  }

  void _onToggleAllReadPermissions(ToggleAllReadPermissionsEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! SetFieldLevelSecurity && currentStep is! EditSelectedField) return;

    final fieldConfiguration = currentStep.fieldConfiguration;
    if (fieldConfiguration == null) return;

    final updatedPermissions = Map<String, FieldPermission>.from(fieldConfiguration.permissions);
    final permissionIds = state.filteredPermissions.map((e) => e.id).toSet();

    for (final permissionId in permissionIds) {
      final permission = updatedPermissions[permissionId];
      if (permission == null) continue;

      final read = event.value;
      updatedPermissions[permissionId] = permission.copyWith(read: read, write: read ? permission.read : false);
    }

    emit(
      state.copyWith(
        step: currentStep.copyWith(fieldConfiguration: fieldConfiguration.copyWith(permissions: updatedPermissions)),
      ),
    );

    add(const FieldCreatorEvent.refreshFilteredPermissions());
  }

  void _onToggleAllWritePermissions(ToggleAllWritePermissionsEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! SetFieldLevelSecurity && currentStep is! EditSelectedField) return;

    final fieldConfiguration = currentStep.fieldConfiguration;
    if (fieldConfiguration == null) return;

    final updatedPermissions = Map<String, FieldPermission>.from(fieldConfiguration.permissions);
    final permissionIds = state.filteredPermissions.map((e) => e.id).toSet();

    for (final permissionId in permissionIds) {
      final permission = updatedPermissions[permissionId];
      if (permission == null) continue;

      final write = event.value;
      updatedPermissions[permissionId] = permission.copyWith(read: write ? true : permission.read, write: write);
    }

    emit(
      state.copyWith(
        step: currentStep.copyWith(fieldConfiguration: fieldConfiguration.copyWith(permissions: updatedPermissions)),
      ),
    );

    add(const FieldCreatorEvent.refreshFilteredPermissions());
  }

  void _onShowOnlyPermissionWithReadAccess(
    ShowOnlyPermissionWithReadAccessEvent event,
    Emitter<FieldCreatorState> emit,
  ) {
    emit(state.copyWith(showOnlyPermissionWithReadAccess: event.value));

    add(const FieldCreatorEvent.refreshFilteredPermissions());
  }

  void _onShowOnlyPermissionWithWriteAccess(
    ShowOnlyPermissionWithWriteAccessEvent event,
    Emitter<FieldCreatorState> emit,
  ) {
    emit(state.copyWith(showOnlyPermissionWithWriteAccess: event.value));

    add(const FieldCreatorEvent.refreshFilteredPermissions());
  }

  void _onRefreshFilteredPermissions(RefreshFilteredPermissionsEvent event, Emitter<FieldCreatorState> emit) {
    final filteredPermissions = state.permissions
        .where((permission) => permission.label.toLowerCase().contains(state.searchQuery?.toLowerCase() ?? ''))
        .where((permission) {
          final showOnlyPermissionWithWriteAccess = state.showOnlyPermissionWithWriteAccess;
          if (showOnlyPermissionWithWriteAccess == null) {
            return true;
          } else {
            final fieldPermission = state.step.fieldConfiguration?.permissions[permission.id];
            return fieldPermission?.write == showOnlyPermissionWithWriteAccess;
          }
        })
        .where((permission) {
          final showOnlyPermissionWithReadAccess = state.showOnlyPermissionWithReadAccess;
          if (showOnlyPermissionWithReadAccess == null) {
            return true;
          } else {
            final fieldPermission = state.step.fieldConfiguration?.permissions[permission.id];
            return fieldPermission?.read == showOnlyPermissionWithReadAccess;
          }
        })
        .sorted((a, b) {
          final comparison = a.label.compareTo(b.label);
          return state.sortOrder == SortOrder.ascending ? comparison : -comparison;
        })
        .toList();

    emit(state.copyWith(filteredPermissions: filteredPermissions));
  }

  void _onUpdateIsLabel(UpdateIsLabelEvent event, Emitter<FieldCreatorState> emit) {
    final currentStep = state.step;
    if (currentStep is! ConfigureSelectedField && currentStep is! EditSelectedField) return;

    final fieldConfiguration = currentStep.fieldConfiguration;
    if (fieldConfiguration is! PlainTextFieldConfiguration) return;

    emit(
      state.copyWith(
        step: currentStep.copyWith(fieldConfiguration: fieldConfiguration.copyWith(isLabel: event.isLabel)),
      ),
    );
  }
}
