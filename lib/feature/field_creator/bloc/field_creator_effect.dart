import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_admin/feature/notification/bloc/app_notification.dart';

part 'field_creator_effect.freezed.dart';

@freezed
sealed class FieldCreatorEffect with _$FieldCreatorEffect {
  const factory FieldCreatorEffect.showNotification({required AppNotification notification}) =
      ShowNotificationFieldCreatorEffect;
}
