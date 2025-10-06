import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification.dart';

part 'app_notification_event.freezed.dart';

@freezed
sealed class AppNotificationEvent with _$AppNotificationEvent {
  const factory AppNotificationEvent.showNotification({required AppNotification notification}) = ShowNotification;

  const factory AppNotificationEvent.hideNotification({required String uuid}) = HideNotification;

  const factory AppNotificationEvent.hideAllNotifications() = HideAllNotifications;
}
