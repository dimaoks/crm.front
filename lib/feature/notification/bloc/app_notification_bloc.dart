import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification_event.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification_state.dart';

final class AppNotificationBloc extends Bloc<AppNotificationEvent, AppNotificationState> {
  AppNotificationBloc() : super(const AppNotificationState(notifications: {})) {
    on<ShowNotification>(_showNotification);
    on<HideNotification>(_hideNotification);
    on<HideAllNotifications>(_hideAllNotifications);
  }

  void _showNotification(ShowNotification event, Emitter<AppNotificationState> emit) {
    final notifications = Map.of(state.notifications);

    final notification = event.notification;
    notifications[notification.uuid] = notification;

    emit(state.copyWith(notifications: notifications));
  }

  void _hideNotification(HideNotification event, Emitter<AppNotificationState> emit) {
    final notifications = Map.of(state.notifications);

    notifications.remove(event.uuid);

    emit(state.copyWith(notifications: notifications));
  }

  void _hideAllNotifications(AppNotificationEvent event, Emitter<AppNotificationState> emit) {
    emit(state.copyWith(notifications: {}));
  }
}
