import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/bloc/base_bloc.dart';
import 'package:platform_admin/domain/model/modification_decorator.dart';
import 'package:platform_admin/domain/repository/metadata_repository.dart';
import 'package:platform_admin/feature/object/bloc/object_event.dart';
import 'package:platform_admin/feature/object/bloc/object_settings_keys.dart';
import 'package:platform_admin/feature/object/bloc/object_state.dart';

final class ObjectBloc extends BaseBloc<ObjectEvent, ObjectState> {
  ObjectBloc({required MetadataRepository metadataRepository})
    : _metadataRepository = metadataRepository,
      super(const ObjectState.loading()) {
    on<FetchObjectEvent>(_onFetchObject);
    on<SelectMenuItemEvent>(_onSelectMenuItem);
    on<SelectFieldEvent>(_onSelectField);
    on<DeleteFieldEvent>(_onDeleteField);
    on<CreateFieldEvent>(_onCreateField);
    on<UpdateLabelEvent>(_onUpdateLabel);
    on<UpdateDescriptionEvent>(_onUpdateDescription);
    on<CancelSettingsChangesEvent>(_onCancelSettingsChanges);
    on<SaveSettingsEvent>(_onSaveSettings);
  }

  final MetadataRepository _metadataRepository;

  Future<void> _onFetchObject(FetchObjectEvent event, Emitter<ObjectState> emit) async {
    await executeLogic(() async {
      final objectApiName = event.objectApiName;
      const notFoundState = ObjectState.error('Object not found');

      if (objectApiName == null || objectApiName.isEmpty) {
        emit(notFoundState);
        return;
      }

      final object = await _metadataRepository.getObjectByApiName(objectApiName);
      emit(object != null ? ObjectState.loaded(object: ModificationDecorator.notEdited(value: object)) : notFoundState);
    }, onError: (error, exception, stackTrace) => emit(ObjectState.error(error.toString())));
  }

  Future<void> _onSelectMenuItem(SelectMenuItemEvent event, Emitter<ObjectState> emit) async {
    final updatedState = state.mapOrNull(
      loaded: (state) => state.copyWith(selectedMenuItem: event.menuItem, selectedField: null),
    );
    if (updatedState != null) emit(updatedState);
  }

  void _onSelectField(SelectFieldEvent event, Emitter<ObjectState> emit) {
    final field = event.field;
    final updatedState = state.mapOrNull(
      loaded: (state) => state.copyWith(selectedField: field.apiName == state.selectedField?.apiName ? null : field),
    );
    if (updatedState != null) emit(updatedState);
  }

  Future<void> _onDeleteField(DeleteFieldEvent event, Emitter<ObjectState> emit) async {
    final field = event.field;

    await executeLogic(() async {
      final object = state.mapOrNull(loaded: (state) => state.object);
      if (object == null) return;

      final success = await _metadataRepository.deleteField(
        objectApiName: object.value.apiName,
        fieldApiName: field.apiName,
      );

      if (success) {
        final updatedState = state.mapOrNull(
          loaded: (state) => state.copyWith(
            selectedField: field.apiName == state.selectedField?.apiName ? null : field,
            object: ModificationDecorator.notEdited(
              value: object.value.copyWith(
                fields: object.value.fields?.where((item) => item.apiName != field.apiName).toList(),
              ),
            ),
          ),
        );
        if (updatedState != null) emit(updatedState);
      }
    });
  }

  Future<void> _onCreateField(CreateFieldEvent event, Emitter<ObjectState> emit) async {
    final field = event.field;

    await executeLogic(
      () async {
        final object = state.mapOrNull(loaded: (state) => state.object);
        if (object == null) return;

        final success = await _metadataRepository.deployMetadataComponents(
          label: 'Create ${field.label}',
          components: [
            {'definition': field.toJson(targetObjectApiName: object.value.apiName), 'type': 'CustomField'},
            ...field.permissions.entries.map(
              (e) => {
                'definition': {
                  'permissionSetApiName': e.value.id,
                  'permissions': [
                    {
                      'component': '${object.value.apiName}.${field.apiName}',
                      'access': {'read': e.value.read, 'write': e.value.write},
                    },
                  ],
                },
                'type': 'Permissions',
              },
            ),
          ],
        );
        if (success) {
          add(ObjectEvent.fetch(objectApiName: object.value.apiName));
        }
      },
      onError: (error, exception, stackTrace) {
        print(error);
        print(exception);
        print(stackTrace);
      },
    );
  }

  Future<void> _onUpdateLabel(UpdateLabelEvent event, Emitter<ObjectState> emit) async {
    final currentState = state;
    if (currentState is! LoadedObjectState) return;

    final object = currentState.object;

    final validationErrors = object.maybeMap(
      orElse: () => <ObjectSettingsKeys, bool>{},
      edited: (state) => {...state.validationErrors ?? {}},
    );

    if (event.label.isEmpty) {
      validationErrors[ObjectSettingsKeys.label] = true;
    } else {
      validationErrors.remove(ObjectSettingsKeys.label);
    }

    final updatedObject = object.map(
      notEdited: (state) => ModificationDecorator.edited(
        value: object.value,
        modifiedValue: object.value.copyWith(label: event.label),
        validationErrors: validationErrors,
      ),
      edited: (state) => state.copyWith(
        modifiedValue: object.value.copyWith(label: event.label),
        validationErrors: validationErrors,
      ),
    );

    emit(currentState.copyWith(object: updatedObject));
  }

  Future<void> _onUpdateDescription(UpdateDescriptionEvent event, Emitter<ObjectState> emit) async {
    final currentState = state;
    if (currentState is! LoadedObjectState) return;

    final object = currentState.object;

    final validationErrors = object.maybeMap(
      orElse: () => <ObjectSettingsKeys, bool>{},
      edited: (state) => {...state.validationErrors ?? {}},
    );

    final updatedObject = object.map(
      notEdited: (state) => ModificationDecorator.edited(
        value: object.value,
        modifiedValue: object.value.copyWith(description: event.description),
        validationErrors: validationErrors,
      ),
      edited: (state) => state.copyWith(
        modifiedValue: object.value.copyWith(description: event.description),
        validationErrors: validationErrors,
      ),
    );

    emit(currentState.copyWith(object: updatedObject));
  }

  Future<void> _onCancelSettingsChanges(CancelSettingsChangesEvent event, Emitter<ObjectState> emit) async {
    final object = state.mapOrNull(loaded: (state) => state.object);
    if (object == null) return;

    emit(
      state.maybeMap(
        orElse: () => state,
        loaded: (state) => state.copyWith(object: ModificationDecorator.notEdited(value: object.value)),
      ),
    );
  }

  Future<void> _onSaveSettings(SaveSettingsEvent event, Emitter<ObjectState> emit) async {
    final object = state.mapOrNull(loaded: (state) => state.object.mapOrNull(edited: (state) => state));
    if (object == null) return;

    await executeLogic(() async {
      final success = await _metadataRepository.deployMetadataComponents(
        label: 'Update ${object.value.label} Settings',
        components: [
          {
            'type': 'CustomObject',
            'definition': {
              'label': object.modifiedValue.label,
              'apiName': object.modifiedValue.apiName,
              'description': object.modifiedValue.description,
              'pluralLabel': '${object.modifiedValue.label}s',
            },
          },
        ],
      );

      if (success) {
        emit(
          state.maybeMap(
            orElse: () => state,
            loaded: (state) => state.copyWith(object: ModificationDecorator.notEdited(value: object.modifiedValue)),
          ),
        );
      }
    });
  }
}
