import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/common/bloc/base_bloc.dart';
import 'package:platform_admin/common/bloc/bloc_concurrency/debounce.dart';
import 'package:platform_admin/common/localization/l10n.dart';
import 'package:platform_admin/domain/model/modification_decorator.dart';
import 'package:platform_admin/domain/model/territories/territory_model.dart';
import 'package:platform_admin/domain/repository/territories/add_territory_config.dart';
import 'package:platform_admin/domain/repository/territories/territories_repository.dart';
import 'package:platform_admin/domain/repository/territories/update_territory_config.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification_bloc.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification_event.dart';
import 'package:platform_admin/feature/territory_model_creator/bloc/territory_model_creator_event.dart';
import 'package:platform_admin/feature/territory_model_creator/bloc/territory_model_creator_state.dart';
import 'package:platform_admin/feature/territory_model_creator/bloc/territory_model_keys.dart';
import 'package:platform_admin/feature/territory_model_creator/data/edit_territory_model.dart';
import 'package:uuid/uuid.dart';

final class TerritoryModelCreatorBloc extends BaseBloc<TerritoryModelCreatorEvent, TerritoryModelCreatorState> {
  TerritoryModelCreatorBloc({
    required AppNotificationBloc notificationBloc,
    required TerritoriesRepository territoriesRepository,
    TerritoryModel? territory,
  }) : _territoriesRepository = territoriesRepository,
       _notificationBloc = notificationBloc,
       super(
         TerritoryModelCreatorState(
           territoryModel: territory == null
               ? ModificationDecorator.creating(value: EditTerritoryModel.empty())
               : ModificationDecorator.notEdited(value: EditTerritoryModel.fromModel(territory)),
         ),
       ) {
    on<CreateEvent>(_onCreateEvent);
    on<UpdateEvent>(_onUpdateEvent);
    on<UpdateNameEvent>(_onUpdateNameEvent, transformer: debounce(const Duration(milliseconds: 300)));
    on<UpdateApiNameEvent>(_onUpdateApiNameEvent, transformer: debounce(const Duration(milliseconds: 300)));
    on<UpdateStartDateEvent>(_onUpdateStartDateEvent);
    on<UpdateEndDateEvent>(_onUpdateEndDateEvent);
    on<UpdateStatusEvent>(_onUpdateStatusEvent);
  }

  final TerritoriesRepository _territoriesRepository;
  final AppNotificationBloc _notificationBloc;

  Future<void> _onUpdateEvent(UpdateEvent event, Emitter<TerritoryModelCreatorState> emit) async {
    final loadingNotification = AppNotification.loading(
      uuid: const Uuid().v4(),
      title: L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MODEL_CREATOR_UPDATING_MODEL'),
    );

    _notificationBloc.add(AppNotificationEvent.showNotification(notification: loadingNotification));

    await executeLogic(
      () async {
        final success = await _territoriesRepository.updateTerritoryModel(
          config: UpdateTerritoryConfig(
            name: state.territoryModel.value.name,
            apiName: state.territoryModel.value.apiName,
            dateFrom: state.territoryModel.value.dateStart!,
            dateTo: state.territoryModel.value.dateEnd!,
            status: state.territoryModel.value.status,
          ),
        );

        if (success) {
          _notificationBloc.add(
            AppNotificationEvent.showNotification(
              notification: AppNotification.success(
                uuid: const Uuid().v4(),
                title: L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MODEL_CREATOR_MODEL_UPDATED'),
              ),
            ),
          );
        }
      },
      onError: (error, exception, stackTrace) {
        if (exception case DioException(:final response)) {
          _handleErrorResponse(response, L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MODEL_CREATOR_MODEL_NOT_UPDATED'));
          return;
        }

        _notificationBloc.add(
          AppNotificationEvent.showNotification(
            notification: AppNotification.error(
              uuid: const Uuid().v4(),
              title: L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MODEL_CREATOR_MODEL_NOT_UPDATED'),
            ),
          ),
        );
      },
    );

    _notificationBloc.add(AppNotificationEvent.hideNotification(uuid: loadingNotification.uuid));
  }

  Future<void> _onCreateEvent(CreateEvent event, Emitter<TerritoryModelCreatorState> emit) async {
    final loadingNotification = AppNotification.loading(
      uuid: const Uuid().v4(),
      title: L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MODEL_CREATOR_CREATING_MODEL'),
    );

    _notificationBloc.add(AppNotificationEvent.showNotification(notification: loadingNotification));

    await executeLogic(
      () async {
        final success = await _territoriesRepository.addTerritoryModel(
          config: AddTerritoryConfig(
            name: state.territoryModel.value.name,
            apiName: state.territoryModel.value.apiName,
            dateFrom: state.territoryModel.value.dateStart!,
            dateTo: state.territoryModel.value.dateEnd!,
            status: state.territoryModel.value.status,
          ),
        );

        if (success) {
          _notificationBloc.add(
            AppNotificationEvent.showNotification(
              notification: AppNotification.success(
                uuid: const Uuid().v4(),
                title: L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MODEL_CREATOR_MODEL_CREATED'),
              ),
            ),
          );
        }
      },
      onError: (error, exception, stackTrace) {
        if (exception case DioException(:final response)) {
          _handleErrorResponse(response, L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MODEL_CREATOR_MODEL_NOT_CREATED'));
          return;
        }

        _notificationBloc.add(
          AppNotificationEvent.showNotification(
            notification: AppNotification.error(
              uuid: const Uuid().v4(),
              title: L10n.of('ADMIN_TOOL.PLATFORM.TERRITORY_MODEL_CREATOR_MODEL_NOT_CREATED'),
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

  void _onUpdateNameEvent(UpdateNameEvent event, Emitter<TerritoryModelCreatorState> emit) {
    final currentState = state;
    final territoryModel = state.territoryModel;
    final validationErrors = territoryModel.maybeMap(
      orElse: () => <TerritoryModelKeys, bool>{},
      edited: (state) => {...state.validationErrors ?? {}},
    );

    if (event.value.isEmpty) {
      validationErrors[TerritoryModelKeys.name] = true;
    } else {
      validationErrors.remove(TerritoryModelKeys.name);
    }

    final updatedObject = territoryModel.map(
      notEdited: (state) => ModificationDecorator.edited(
        value: territoryModel.value,
        modifiedValue: territoryModel.value.copyWith(name: event.value),
        validationErrors: validationErrors,
      ),
      edited: (state) => state.copyWith(
        modifiedValue: state.modifiedValue.copyWith(name: event.value),
        validationErrors: validationErrors,
      ),
      creating: (state) => state.copyWith(
        value: state.value.copyWith(name: event.value),
        validationErrors: validationErrors,
      ),
    );

    emit(currentState.copyWith(territoryModel: updatedObject));
  }

  void _onUpdateApiNameEvent(UpdateApiNameEvent event, Emitter<TerritoryModelCreatorState> emit) {
    final currentState = state;
    final territoryModel = state.territoryModel;
    final validationErrors = territoryModel.maybeMap(
      orElse: () => <TerritoryModelKeys, bool>{},
      edited: (state) => {...state.validationErrors ?? {}},
    );

    final updatedObject = territoryModel.map(
      notEdited: (state) => ModificationDecorator.edited(
        value: territoryModel.value,
        modifiedValue: territoryModel.value.copyWith(apiName: event.value),
        validationErrors: validationErrors,
      ),
      edited: (state) => state.copyWith(
        modifiedValue: state.modifiedValue.copyWith(apiName: event.value),
        validationErrors: validationErrors,
      ),
      creating: (state) => state.copyWith(
        value: state.value.copyWith(apiName: event.value),
        validationErrors: validationErrors,
      ),
    );

    emit(currentState.copyWith(territoryModel: updatedObject));
  }

  void _onUpdateStartDateEvent(UpdateStartDateEvent event, Emitter<TerritoryModelCreatorState> emit) {
    final currentState = state;
    final territoryModel = state.territoryModel;
    final validationErrors = territoryModel.maybeMap(
      orElse: () => <TerritoryModelKeys, bool>{},
      edited: (state) => {...state.validationErrors ?? {}},
    );

    if (event.value == null ||
        event.value!.isBefore(TerritoryModelCreatorState.minDate) ||
        event.value!.isAfter(TerritoryModelCreatorState.maxDate)) {
      validationErrors[TerritoryModelKeys.startDate] = true;
    } else {
      validationErrors.remove(TerritoryModelKeys.startDate);

      // validate end date as well
      if (event.value != null &&
          event.value!.isAfter(state.territoryModel.value.dateEnd ?? TerritoryModelCreatorState.maxDate)) {
        validationErrors[TerritoryModelKeys.endDate] = true;
      } else {
        validationErrors.remove(TerritoryModelKeys.endDate);
      }
    }

    final updatedObject = territoryModel.map(
      notEdited: (state) => ModificationDecorator.edited(
        value: territoryModel.value,
        modifiedValue: territoryModel.value.copyWith(dateStart: event.value),
        validationErrors: validationErrors,
      ),
      edited: (state) => state.copyWith(
        modifiedValue: state.modifiedValue.copyWith(dateStart: event.value),
        validationErrors: validationErrors,
      ),
      creating: (state) => state.copyWith(
        value: state.value.copyWith(dateStart: event.value),
        validationErrors: validationErrors,
      ),
    );

    emit(currentState.copyWith(territoryModel: updatedObject));
  }

  void _onUpdateEndDateEvent(UpdateEndDateEvent event, Emitter<TerritoryModelCreatorState> emit) {
    final currentState = state;
    final territoryModel = state.territoryModel;
    final validationErrors = territoryModel.maybeMap(
      orElse: () => <TerritoryModelKeys, bool>{},
      edited: (state) => {...state.validationErrors ?? {}},
    );

    if (event.value == null ||
        event.value!.isBefore(state.territoryModel.value.dateStart ?? TerritoryModelCreatorState.minDate) ||
        event.value!.isAfter(TerritoryModelCreatorState.maxDate)) {
      validationErrors[TerritoryModelKeys.endDate] = true;
    } else {
      validationErrors.remove(TerritoryModelKeys.endDate);
    }

    final updatedObject = territoryModel.map(
      notEdited: (state) => ModificationDecorator.edited(
        value: territoryModel.value,
        modifiedValue: territoryModel.value.copyWith(dateEnd: event.value),
        validationErrors: validationErrors,
      ),
      edited: (state) => state.copyWith(
        modifiedValue: state.modifiedValue.copyWith(dateEnd: event.value),
        validationErrors: validationErrors,
      ),
      creating: (state) => state.copyWith(
        value: state.value.copyWith(dateEnd: event.value),
        validationErrors: validationErrors,
      ),
    );

    emit(currentState.copyWith(territoryModel: updatedObject));
  }

  void _onUpdateStatusEvent(UpdateStatusEvent event, Emitter<TerritoryModelCreatorState> emit) {
    final currentState = state;
    final territoryModel = state.territoryModel;
    final validationErrors = territoryModel.maybeMap(
      orElse: () => <TerritoryModelKeys, bool>{},
      edited: (state) => {...state.validationErrors ?? {}},
    );

    final updatedObject = territoryModel.map(
      notEdited: (state) => ModificationDecorator.edited(
        value: territoryModel.value,
        modifiedValue: territoryModel.value.copyWith(status: event.value),
        validationErrors: validationErrors,
      ),
      edited: (state) => state.copyWith(
        modifiedValue: state.modifiedValue.copyWith(status: event.value),
        validationErrors: validationErrors,
      ),
      creating: (state) => state.copyWith(
        value: state.value.copyWith(status: event.value),
        validationErrors: validationErrors,
      ),
    );

    emit(currentState.copyWith(territoryModel: updatedObject));
  }
}
