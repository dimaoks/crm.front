import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/bloc/base_bloc.dart';
import 'package:platform_admin/common/bloc/effect_mixin.dart';
import 'package:platform_admin/common/constants/app_constants.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/common/utils/api_name_converter.dart';
import 'package:platform_admin/domain/model/deploy_action.dart';
import 'package:platform_admin/domain/model/modification_decorator.dart';
import 'package:platform_admin/domain/model/object_metadata.dart';
import 'package:platform_admin/domain/repository/metadata_repository.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification_bloc.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification_event.dart';
import 'package:platform_admin/feature/object/bloc/object_effect.dart';
import 'package:platform_admin/feature/object/bloc/object_event.dart';
import 'package:platform_admin/feature/object/bloc/object_settings_keys.dart';
import 'package:platform_admin/feature/object/bloc/object_state.dart';
import 'package:platform_admin/feature/object/data/object_menu_item.dart';
import 'package:uuid/uuid.dart';

final class ObjectBloc extends BaseBloc<ObjectEvent, ObjectState> with EffectsMixin<ObjectEffect, ObjectState> {
  ObjectBloc({required MetadataRepository metadataRepository, required AppNotificationBloc notificationBloc})
    : _metadataRepository = metadataRepository,
      _notificationBloc = notificationBloc,
      super(const ObjectState.loading()) {
    on<FetchObjectEvent>(_onFetchObject);
    on<SelectMenuItemEvent>(_onSelectMenuItem);
    on<SelectFieldEvent>(_onSelectField);
    on<DeleteFieldEvent>(_onDeleteField);
    on<DeployFieldEvent>(_onDeployField);
    on<UpdateLabelEvent>(_onUpdateLabel);
    on<UpdateDescriptionEvent>(_onUpdateDescription);
    on<CancelSettingsChangesEvent>(_onCancelSettingsChanges);
    on<SaveSettingsEvent>(_onSaveSettings);
    on<CreateObjectEvent>(_onCreateObject);
  }

  final MetadataRepository _metadataRepository;
  final AppNotificationBloc _notificationBloc;

  Future<void> _onFetchObject(FetchObjectEvent event, Emitter<ObjectState> emit) async {
    await executeLogic(() async {
      final objectApiName = event.objectApiName;
      const notFoundState = ObjectState.error('Object not found');

      if (objectApiName == AppConstants.createObjectApiName) {
        emit(
          ObjectState.loaded(
            object: ModificationDecorator.creating(value: ObjectMetadata.empty()),
            selectedMenuItem: ObjectMenuItem.settings,
            allowedMenuItems: {ObjectMenuItem.settings},
          ),
        );
        return;
      }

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

    final loadingNotification = AppNotification.loading(
      uuid: const Uuid().v4(),
      title: L10n.of('ADMIN_TOOL.PLATFORM.DELETING_FIELD'),
    );
    _notificationBloc.add(AppNotificationEvent.showNotification(notification: loadingNotification));

    await executeLogic(
      () async {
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

          _notificationBloc.add(
            AppNotificationEvent.showNotification(
              notification: AppNotification.success(
                uuid: const Uuid().v4(),
                title: L10n.of('ADMIN_TOOL.PLATFORM.FIELD_DELETED'),
              ),
            ),
          );
        }
      },
      onError: (error, exception, stackTrace) => _notificationBloc.add(
        AppNotificationEvent.showNotification(
          notification: AppNotification.error(
            uuid: const Uuid().v4(),
            title: L10n.of('ADMIN_TOOL.PLATFORM.FIELD_NOT_DELETED'),
          ),
        ),
      ),
    );

    _notificationBloc.add(AppNotificationEvent.hideNotification(uuid: loadingNotification.uuid));
  }

  Future<void> _onDeployField(DeployFieldEvent event, Emitter<ObjectState> emit) async {
    final field = event.field;
    final loadingNotification = AppNotification.loading(
      uuid: const Uuid().v4(),
      title: event.action == DeployAction.create
          ? L10n.of('ADMIN_TOOL.PLATFORM.CREATING_FIELD')
          : L10n.of('ADMIN_TOOL.PLATFORM.UPDATING_FIELD'),
    );
    _notificationBloc.add(AppNotificationEvent.showNotification(notification: loadingNotification));

    await executeLogic(
      () async {
        final object = state.mapOrNull(loaded: (state) => state.object);
        if (object == null) return;

        final success = await _metadataRepository.deployMetadataComponents(
          label: 'Create Field',
          components: [
            {
              'definition': field.toJson(targetObjectApiName: object.value.apiName),
              'type': 'CustomField',
              'action': event.action.key,
            },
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
          _notificationBloc.add(
            AppNotificationEvent.showNotification(
              notification: AppNotification.success(
                uuid: const Uuid().v4(),
                title: event.action == DeployAction.create
                    ? L10n.of('ADMIN_TOOL.PLATFORM.FIELD_CREATED')
                    : L10n.of('ADMIN_TOOL.PLATFORM.FIELD_UPDATED'),
              ),
            ),
          );
        } else {
          _notificationBloc.add(
            AppNotificationEvent.showNotification(
              notification: AppNotification.error(
                uuid: const Uuid().v4(),
                title: event.action == DeployAction.create
                    ? L10n.of('ADMIN_TOOL.PLATFORM.FIELD_NOT_CREATED')
                    : L10n.of('ADMIN_TOOL.PLATFORM.FIELD_NOT_UPDATED'),
              ),
            ),
          );
        }
      },
      onError: (error, exception, stackTrace) {
        if (exception case DioException(:final response)) {
          _handleErrorResponse(
            response,
            event.action == DeployAction.create
                ? L10n.of('ADMIN_TOOL.PLATFORM.FIELD_NOT_CREATED')
                : L10n.of('ADMIN_TOOL.PLATFORM.FIELD_NOT_UPDATED'),
          );
          return;
        }

        _notificationBloc.add(
          AppNotificationEvent.showNotification(
            notification: AppNotification.error(
              uuid: const Uuid().v4(),
              title: event.action == DeployAction.create
                  ? L10n.of('ADMIN_TOOL.PLATFORM.FIELD_NOT_CREATED')
                  : L10n.of('ADMIN_TOOL.PLATFORM.FIELD_NOT_UPDATED'),
            ),
          ),
        );
      },
    );

    _notificationBloc.add(AppNotificationEvent.hideNotification(uuid: loadingNotification.uuid));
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
        modifiedValue: state.modifiedValue.copyWith(label: event.label),
        validationErrors: validationErrors,
      ),
      creating: (state) => state.copyWith(
        value: state.value.copyWith(label: event.label, apiName: ApiNameConverter.labelToApiName(event.label)),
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
        modifiedValue: state.modifiedValue.copyWith(description: event.description),
        validationErrors: validationErrors,
      ),
      creating: (state) => state.copyWith(
        value: state.value.copyWith(description: event.description),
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

    final loadingNotification = AppNotification.loading(
      uuid: const Uuid().v4(),
      title: L10n.of('ADMIN_TOOL.PLATFORM.SAVING_CHANGES'),
    );

    _notificationBloc.add(AppNotificationEvent.showNotification(notification: loadingNotification));

    await executeLogic(
      () async {
        final success = await _metadataRepository.deployMetadataComponents(
          label: 'Update Settings',
          components: [
            {
              'type': 'CustomObject',
              'action': DeployAction.update.key,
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

          _notificationBloc.add(
            AppNotificationEvent.showNotification(
              notification: AppNotification.success(
                uuid: const Uuid().v4(),
                title: L10n.of('ADMIN_TOOL.PLATFORM.CHANGES_SAVED'),
              ),
            ),
          );
        }
      },
      onError: (error, exception, stackTrace) {
        _notificationBloc.add(
          AppNotificationEvent.showNotification(
            notification: AppNotification.error(
              uuid: const Uuid().v4(),
              title: L10n.of('ADMIN_TOOL.PLATFORM.CHANGES_NOT_SAVED'),
            ),
          ),
        );
      },
    );

    _notificationBloc.add(AppNotificationEvent.hideNotification(uuid: loadingNotification.uuid));
  }

  Future<void> _onCreateObject(CreateObjectEvent event, Emitter<ObjectState> emit) async {
    final object = state.mapOrNull(loaded: (state) => state.object.mapOrNull(creating: (state) => state));
    if (object == null) return;

    final loadingNotification = AppNotification.loading(
      uuid: const Uuid().v4(),
      title: L10n.of('ADMIN_TOOL.PLATFORM.CREATING_OBJECT'),
    );

    _notificationBloc.add(AppNotificationEvent.showNotification(notification: loadingNotification));

    await executeLogic(
      () async {
        final success = await _metadataRepository.deployMetadataComponents(
          label: 'Create Object',
          components: [
            {
              'type': 'CustomObject',
              'action': DeployAction.create.key,
              'definition': {
                'label': object.value.label,
                'apiName': object.value.apiName,
                'description': object.value.description,
                'pluralLabel': '${object.value.label}s',
              },
            },
          ],
        );

        if (success) {
          emit(
            state.maybeMap(
              orElse: () => state,
              loaded: (state) => state.copyWith(
                object: ModificationDecorator.notEdited(value: object.value),
                selectedMenuItem: ObjectMenuItem.settings,
                allowedMenuItems: {ObjectMenuItem.settings, ObjectMenuItem.field, ObjectMenuItem.ols},
              ),
            ),
          );

          _notificationBloc.add(
            AppNotificationEvent.showNotification(
              notification: AppNotification.success(
                uuid: const Uuid().v4(),
                title: L10n.of('ADMIN_TOOL.PLATFORM.OBJECT_CREATED'),
              ),
            ),
          );

          addEffect(ObjectCreatedEffect(apiName: object.value.apiName));
        }
      },
      onError: (error, exception, stackTrace) {
        if (exception case DioException(:final response)) {
          _handleErrorResponse(response, L10n.of('ADMIN_TOOL.PLATFORM.OBJECT_NOT_CREATED'));
          return;
        }

        _notificationBloc.add(
          AppNotificationEvent.showNotification(
            notification: AppNotification.error(
              uuid: const Uuid().v4(),
              title: L10n.of('ADMIN_TOOL.PLATFORM.OBJECT_NOT_CREATED'),
            ),
          ),
        );
      },
    );

    _notificationBloc.add(AppNotificationEvent.hideNotification(uuid: loadingNotification.uuid));
  }

  void _handleErrorResponse(final Response<dynamic>? response, final String fallbackMessage) {
    if (response?.statusCode == 409) {
      _notificationBloc.add(
        AppNotificationEvent.showNotification(
          notification: AppNotification.error(
            uuid: const Uuid().v4(),
            title: L10n.of('ADMIN_TOOL.PLATFORM.OBJECT_ALREADY_EXISTS'),
          ),
        ),
      );
    } else {
      _notificationBloc.add(
        AppNotificationEvent.showNotification(
          notification: AppNotification.error(uuid: const Uuid().v4(), title: fallbackMessage),
        ),
      );
    }
  }
}
