import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_notification.freezed.dart';

@freezed
sealed class AppNotification with _$AppNotification {
  const AppNotification._();

  const factory AppNotification.loading({
    required String uuid,
    required String title,
    @Default(false) bool autoDismiss,
    int? durationSeconds,
  }) = LoadingNotification;

  const factory AppNotification.error({
    required String uuid,
    required String title,
    @Default(true) bool autoDismiss,
    int? durationSeconds,
  }) = WarningNotification;

  const factory AppNotification.warning({
    required String uuid,
    required String title,
    @Default(true) bool autoDismiss,
    int? durationSeconds,
  }) = ErrorNotification;

  const factory AppNotification.success({
    required String uuid,
    required String title,
    @Default(true) bool autoDismiss,
    int? durationSeconds,
  }) = SuccessNotification;

  bool get isLoading => this is LoadingNotification;

  bool get isWarning => this is WarningNotification || this is ErrorNotification;
}
