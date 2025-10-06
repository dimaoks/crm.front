import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification.dart';

part 'app_notification_state.freezed.dart';

@freezed
abstract class AppNotificationState with _$AppNotificationState {
  const factory AppNotificationState({required Map<String, AppNotification> notifications}) = _AppNotificationState;
}
